From: "SrEstegosaurio" <SrEstegosaurio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot 4 RC 1 Isn't Openning At All
Date: Sat, 18 Feb 2023 14:03:50 +0000
Message-ID: <216940.c1435676170@nixpkgs.nixlore.dev>
In-Reply-To: <216940@nixpkgs.nixlore.dev>
References: <216940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216940#issuecomment-1435676170
X-GitHub-Login: SrEstegosaurio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to launch it using the same flake as above but I've encountered a different error.
I've got the following output:
```
Godot Engine v4.0.rc.custom_build - https://godotengine.org/
OpenGL API 3.3.0 NVIDIA 525.60.11 - Compatibility - Using Device: NVIDIA Corporation - NVIDIA GeForce GTX 1060 6GB
 
godot: xcb_io.c:626: _XAllocID: Assertion `ret != inval_id' failed.
Aborted (core dumped)
```
In this case Godot starts and shows a loading screen _(with the name and logo)_ during one to two seconds, after that the program crashes. 

#### Aditional Info
---
The output of: `nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.11, NixOS, 23.05 (Stoat), 23.05.20221203.61a8a98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.11"`
 - channels(srestegosaurio): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
