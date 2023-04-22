From: "betalars" <betalars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please patch numpy versioning issue in blender
Date: Sat, 22 Apr 2023 12:25:02 +0000
Message-ID: <227607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227607
X-GitHub-Login: betalars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[See bug report in the gltf importer]( https://github.com/KhronosGroup/glTF-Blender-IO/issues/1844)

### Steps To Reproduce
1. open blender
2. try to import a gltf model
3. you get a huge error, but no model

### Additional context
[This is already patched in arch](https://bugs.archlinux.org/task/77376) and will be fixed with blender 3.5. But as that is probably still a few months away, I would actually quite like to continue using blender on nix until then.

### Notify maintainers
@goibhniu @veprbl

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.24, NixOS, 23.05 (Stoat), 23.05pre475225.645bc49f34f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos, nixpkgs"`
 - channels(betalars): `"nixos, nixpkgs"`
 - nixpkgs: `/home/betalars/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227607
