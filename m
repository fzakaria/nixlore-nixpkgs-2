From: "nesnera" <nesnera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: broken GNOME Authenticator
Date: Mon, 11 Apr 2022 12:51:29 +0000
Message-ID: <168272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168272
X-GitHub-Login: nesnera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Package ‘authenticator-4.0.3’ in /nix/store/a9y4fzm81l0pv0kp7dkrzp22c94wjkcm-nixos-21.11.335677.ceaca998029/nixos/pkgs/applications/misc/authenticator/default.nix:95 is marked as broken, refusing to evaluate.

### Steps To Reproduce
Steps to reproduce the behavior:
1. # nix-env -iA nixos.authenticator

### Notify maintainers

@dotlambda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.3, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335677.ceaca998029"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168272
