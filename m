From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.freon fails to build successfully
Date: Tue, 23 Aug 2022 19:25:09 +0000
Message-ID: <188077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188077
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *X*

### Build log
```
error: builder for '/nix/store/x4nqrz2zl51sxmgvdds7v5frw56zx150-gnome-shell-extension-freon-48.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/6mpsjbp6jgxv9qlfk629m4sglannppb2-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ibn0484j5n1dx0rjr13jci2pfhjqdqyj-nixos-system-nixos-22.05.2609.52527082ea2.drv' failed to build
```
### Additional context
Add any other context about the problem here.

### Notify maintainers
@piegamesde

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.17, NixOS, 22.05 (Quokka), 22.05.2609.52527082ea2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188077
