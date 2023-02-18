From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zellij stopped working
Date: Sat, 18 Feb 2023 13:46:04 +0000
Message-ID: <216961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216961
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Currently `zellij` fails to start. See more context about the issue at https://github.com/zellij-org/zellij/issues/2170.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install zellij from current master/ nixos-unstable
2. start `zellij`

### Expected behavior
Should not quit with `Received empty message from server`

### Notify maintainers
@therealansh @_0x4A6F @abbe @thehedgeh0g


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 23.05 (Stoat), 23.05.20230216.ac1f5b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216961
