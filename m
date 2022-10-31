From: "Francesco149" <Francesco149@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloudflare-dyndns should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.
Date: Mon, 31 Oct 2022 00:44:46 +0000
Message-ID: <198736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198736
X-GitHub-Login: Francesco149
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `nixpkgs#cloudflare-dyndns`

### Build log
```
$ nix build nixpkgs\#cloudflare-dyndns
error: cloudflare-dyndns should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.
```
### Additional context
started happening after I updated my flake. assuming the package needs to be updated due to breaking changes

### Notify maintainers

@lovesegfault @fabaff

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.72, NixOS, 22.11 (Raccoon), 22.11.20221025.f994293`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(loli): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198736
