From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `yaml-to-dhall` is not included in `dhall-json`
Date: Sat, 29 Jan 2022 23:14:03 +0000
Message-ID: <157325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157325
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Dhall claims to include an executable `yaml-to-dhall` ([source](https://twitter.com/dhall_lang/status/1144289285689860096?lang=en)). I'm able to find `dhall-to-yaml`, but not `yaml-to-dhall`:
```
❯ nix-shell -p dhall dhall-json
these paths will be fetched (1.84 MiB download, 11.15 MiB unpacked):
  /nix/store/5c2dzhv8bz8rabqkg12wvviwwc6ybpvx-dhall-1.39.0
copying path '/nix/store/5c2dzhv8bz8rabqkg12wvviwwc6ybpvx-dhall-1.39.0' from 'https://cache.nixos.org'...

[nix-shell:~/dev/nixpkgs-upkeep]$ dhall-to-yaml --version
1.7.7

[nix-shell:~/dev/nixpkgs-upkeep]$ yaml-to-dhall
yaml-to-dhall: command not found
```
### Steps To Reproduce
Illustrated above.

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
n/a

### Additional context
n/a

### Notify maintainers

@Gabriel439
(I had a hard time tracking down how dhall/dhall-json are packaged, and was not able to find a `meta.maintainers`, but this is my best guess 🤷)

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"                                       
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.91, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335376.610d4ea2750, nix-ld"`
 - channels(skainswo): `"home-manager, nixpkgs-unstable-22.05pre343295.adf7f03d3bf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157325
