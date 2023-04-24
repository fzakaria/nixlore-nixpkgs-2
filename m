From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: 3.3.1 -> 3.4.1
Date: Mon, 24 Apr 2023 21:32:06 +0000
Message-ID: <208434.c1520854512@nixpkgs.nixlore.dev>
In-Reply-To: <208434@nixpkgs.nixlore.dev>
References: <208434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208434#issuecomment-1520854512
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phpcitizen There are some errors with Blender 3.5 that I wasn't able to fix:

```
Failed to open dir (No such file or directory): /run/user/1000/gvfs/
Traceback (most recent call last):
  File "/nix/store/12flyagsl093mcny0xbaj6250b7qlb3b-blender-3.5.0/share/blender/3.5/scripts/modules/addon_utils.py", line 333, in enable
    mod = __import__(module_name)
ModuleNotFoundError: No module named 'io_anim_bvh'
Traceback (most recent call last):
  File "/nix/store/12flyagsl093mcny0xbaj6250b7qlb3b-blender-3.5.0/share/blender/3.5/scripts/modules/addon_utils.py", line 333, in enable
    mod = __import__(module_name)
ModuleNotFoundError: No module named 'io_curve_svg'
Traceback (most recent call last):
  File "/nix/store/12flyagsl093mcny0xbaj6250b7qlb3b-blender-3.5.0/share/blender/3.5/scripts/modules/addon_utils.py", line 333, in enable
    mod = __import__(module_name)
ModuleNotFoundError: No module named 'io_mesh_ply'
Traceback (most recent call last):
  File "/nix/store/12flyagsl093mcny0xbaj6250b7qlb3b-blender-3.5.0/share/blender/3.5/scripts/modules/addon_utils.py", line 333, in enable
    mod = __import__(module_name)
ModuleNotFoundError: No module named 'io_mesh_stl'
Traceback (most recent call last):
  File "/nix/store/12flyagsl093mcny0xbaj6250b7qlb3b-blender-3.5.0/share/blender/3.5/scripts/modules/addon_utils.py", line 333, in enable
    mod = __import__(module_name)
ModuleNotFoundError: No module named 'io_mesh_uv_layout'
Traceback (most recent call last):
  File "/nix/store/12flyagsl093mcny0xbaj6250b7qlb3b-blender-3.5.0/share/blender/3.5/scripts/modules/addon_utils.py", line 333, in enable
    mod = __import__(module_name)
ModuleNotFoundError: No module named 'io_scene_fbx'
Traceback (most recent call last):
  File "/nix/store/12flyagsl093mcny0xbaj6250b7qlb3b-blender-3.5.0/share/blender/3.5/scripts/modules/addon_utils.py", line 333, in enable
    mod = __import__(module_name)
ModuleNotFoundError: No module named 'io_scene_gltf2'
Traceback (most recent call last):
  File "/nix/store/12flyagsl093mcny0xbaj6250b7qlb3b-blender-3.5.0/share/blender/3.5/scripts/modules/addon_utils.py", line 333, in enable
    mod = __import__(module_name)
ModuleNotFoundError: No module named 'io_scene_obj'
Traceback (most recent call last):
  File "/nix/store/12flyagsl093mcny0xbaj6250b7qlb3b-blender-3.5.0/share/blender/3.5/scripts/modules/addon_utils.py", line 333, in enable
    mod = __import__(module_name)
ModuleNotFoundError: No module named 'io_scene_x3d'
Traceback (most recent call last):
  File "/nix/store/12flyagsl093mcny0xbaj6250b7qlb3b-blender-3.5.0/share/blender/3.5/scripts/modules/addon_utils.py", line 333, in enable
    mod = __import__(module_name)
ModuleNotFoundError: No module named 'pose_library'
```

So if anybody has any ideas on what's going on or how to fix it, that would be great.
