From: "developer-guy" <developer-guy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cosign
Date: Mon, 27 Feb 2023 14:32:27 +0000
Message-ID: <218621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218621
X-GitHub-Login: developer-guy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix-build -E 'with import <nixpkgs> {}; callPackage ./pkgs/tools/security/cosign/default.nix {}'

### Build log
```
error: Function called without required argument "PCSC" at /Users/batuhan.apaydin/workspace/projects/personal/poc/nixpkgs/pkgs
/tools/security/cosign/default.nix:1
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@lesuisse @jk

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - channels(batuhan.apaydin): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
/cc @cpanato

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218621
