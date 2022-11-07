From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php-parallel lint fails to build
Date: Mon, 07 Nov 2022 08:39:33 +0000
Message-ID: <199994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199994
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I try to use php-parallel-lint in a nix expression it fails to build

### Steps To Reproduce

`nix shell nixpkgs\#php.packages.php-parallel-lint`

### Expected behavior

Get a shell with php-parallel-lint installed 

### Logs
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/zg4r41nmjznf5zv4ksz236av5ragavb0-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Generating autoload files
Generated autoload files


  Command "build" is not defined.


```


### Notify maintainers
@jtojnar, (how can I ping the team "php" from the nix expression?)

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.75, NixOS, 22.11 (Raccoon), 22.11.20221025.f994293`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/store/c2la594kmk73rs39s8x9k49bmlmxshi5-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199994
