From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fprintd: fails on pypamtest
Date: Thu, 27 Oct 2022 10:07:42 +0000
Message-ID: <198038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198038
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.fprintd.enable = true;`

### Build log

Short:
```console
error: pypamtest should use `buildPythonPackage` or `toPythonModule` if it is to be part of the Python packages set.
```
Long: https://paste.sr.ht/~toastal/08576277d766feeca0c8b7bdda9783a8814c89bb

### Additional context
Add any other context about the problem here.

### Notify maintainers

Unsure

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                    nixcfg 
these 4 paths will be fetched (1.60 MiB download, 10.09 MiB unpacked):
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.3, NixOS, 22.11 (Raccoon), 22.11.20221027.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(toastal): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198038
