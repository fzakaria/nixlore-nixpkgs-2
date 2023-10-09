From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustdesk: can not display any CJK characters on GNOME wayland
Date: Mon, 09 Oct 2023 01:51:10 +0000
Message-ID: <259890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259890
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It looks like rustdesk in NixOS cannot display any CJK characters on GNOME wayland. See below for screenshot (some information were marked out for privacy).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download rustdesk
2. Open it under GNOME wayland
3. Switch to any languages that requires displaying CJK characters (Japanese, Chinese, etc.)

### Expected behavior
rustdesk should display any CJK characters correctly.

### Screenshots
![截图 2023-10-09 09-39-42](https://github.com/NixOS/nixpkgs/assets/65808665/271edd09-a6c5-480e-b40e-d06e1c4df8f4)

### Additional context
I also packaged a rustdesk distribution directly from official binary for testing, and it works without this issue. So maybe we should not blame upstream. See https://github.com/nix-community/nur-combined/blob/master/repos/pokon548/pkgs/rustdesk-bin/default.nix

### Notify maintainers
@ocfox @leixb

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.20231006.87828a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/g68f5abh3xhcz8xsdlfw7wkgkkcx3nwy-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259890
