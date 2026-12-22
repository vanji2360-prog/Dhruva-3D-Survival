
extends Node3D

func _ready():
    create_world()
    create_player()
    create_beast()

func create_world():
    var ground = MeshInstance3D.new()
    var mesh = BoxMesh.new()
    mesh.size = Vector3(50, 1, 50)
    ground.mesh = mesh
    ground.position.y = -0.5
    add_child(ground)

    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.12, 0.35, 0.12)
    ground.material_override = material

func create_player():
    var player = CharacterBody3D.new()
    player.name = "Dhruva"
    player.position = Vector3(0, 1, 0)
    add_child(player)

    var body = MeshInstance3D.new()
    var mesh = CapsuleMesh.new()
    body.mesh = mesh
    body.position.y = 1
    player.add_child(body)

func create_beast():
    var beast = MeshInstance3D.new()
    beast.name = "Forest_Beast"
    var mesh = SphereMesh.new()
    mesh.radius = 1
    beast.mesh = mesh
    beast.position = Vector3(5, 1, -5)
    add_child(beast)
