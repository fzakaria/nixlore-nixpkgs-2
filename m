From: "K1aymore" <K1aymore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] minecraft-fabric-servers: init at 1.14.4 to 1.18.2
Date: Thu, 31 Mar 2022 03:31:11 +0000
Message-ID: <166525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166525
X-GitHub-Login: K1aymore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Added a package for Minecraft servers with the Fabric modloader.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Ran `sudo nixos-rebuild test -I nixpkgs=<directory> --fast` with `services.minecraft-server.package = pkgs.minecraftFabricServers.fabric;`

Also tested with `services.minecraft-server.package = pkgs.minecraftFabricServers.fabric-1-14;` to test installing different Minecraft versions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166525
base-commit: 4dbe6fbd696551fb9d03be52940e94060420846d
