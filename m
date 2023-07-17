From: "diegueins680" <diegueins680@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problems upgrading nixos
Date: Mon, 17 Jul 2023 16:03:42 +0000
Message-ID: <243997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243997
X-GitHub-Login: diegueins680
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I can't upgrade nixos due to the following errors:
```
[think@nixos:~]$ sudo nixos-rebuild switch --upgrade --show-trace
unpacking channels...
error:
       … while realising the context of a path

       at «string»:1:6:

            1| with import <nixpkgs/nixos> {}; config.system.build.nixos-rebuild
             |      ^

       error: failed to open archive: Unrecognized archive format
building Nix...
error: failed to open archive: Unrecognized archive format
error: failed to open archive: Unrecognized archive format
error: failed to open archive: Unrecognized archive format
/tmp/nixos-rebuild.lhpCjD/nix
error: failed to open archive: Unrecognized archive format
building the system configuration...
error: failed to open archive: Unrecognized archive format

```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Run sudo nixos-rebuild switch --upgrade

### Expected behavior
The system gets upgraded

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[think@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
error: failed to open archive: Unrecognized archive format
(use '--show-trace' to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243997
