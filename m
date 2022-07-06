From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lp_solve: broken on aarch64-darwin
Date: Wed, 06 Jul 2022 20:20:11 +0000
Message-ID: <180388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180388
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```bash
$ nix-shell -p lp_solve

[nix-shell:~]$ lp_solve --help
Killed: 9
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p lp_solve`
2. `lp_solve --help`

### Expected behavior
```bash
[nix-shell:~]$ lp_solve --help
Usage of lp_solve version 5.5.2.11:
lp_solve [options] [[<]input_file]
List of options:
...
```
### Notify maintainers

@smancill @smironov

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.5.0, macOS 12.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(user): `"darwin, home-manager, nixpkgs"`
 - channels(root): `"darwin, home-manager, nixpkgs"`
 - nixpkgs: `/Users/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180388
