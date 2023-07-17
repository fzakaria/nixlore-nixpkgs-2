From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Drawio >=21.5.0 crashing on wayland
Date: Mon, 17 Jul 2023 08:14:00 +0000
Message-ID: <243934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243934
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

A segfault occurs when trying to start drawio on wayland.
This seems to be due to the use of electron 25 as replacing it with electron 24 fixes the issue.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run drawio on a wayland setup

### Expected behavior
The program shall run.

### Additional context
This bug is mentioned in #239585. Other electron based packages are also impacted (#238416)
@DarkOnion0 @alyssais 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.9-xanmod1, NixOS, 23.11 (Tapir), 23.11.20230709.408c0e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243934
