From: "me00001" <me00001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paper-note: build failed
Date: Sat, 21 Jan 2023 20:10:04 +0000
Message-ID: <211985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211985
X-GitHub-Login: me00001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. be in nixos-unstable
2. upgrade
3. paper-note build will failed
### Build log
https://paste.dismail.de/?c7d3b6c1b6897ee4#Eme9MdchDD3uFhVyGj72tDsVbnuj2QSZ3d6NzmCL68Wo

### Additional context
Add any other context about the problem here.
```
Dependency libadwaita-1 found: NO found 1.2.1 but need: '1.2.0'
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency libadwaita-1 found: NO 
```
### Notify maintainers

@j0lol
me@j0.lol

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3, NixOS, 23.05 (Stoat), 23.05pre443927.6dccdc45851`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - channels(suliman): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211985
