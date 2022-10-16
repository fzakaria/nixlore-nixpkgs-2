From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: handbrake: add vaapi and quicksync support
Date: Sun, 16 Oct 2022 04:21:04 +0000
Message-ID: <196235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196235
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Handbrake lacks vaapi and quicksync support for intel, and i presume, vaapi for amd as well. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Handbrake
2. Try to use VAAPI encoders
3. Fail.

### Expected behavior
VAAPI and QSV encoders are present and usable.

### Notify maintainers
@wmertens @Anton-Latukha 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
m911t at Taihou in ~ % nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.12-zen1, NixOS, 22.11 (Raccoon), 22.11pre417511.4428e233129`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196235
