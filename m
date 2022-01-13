From: "llirium" <llirium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libjxl-0.6.1 fails to build on i686 architechture in nixos-unstable
Date: Thu, 13 Jan 2022 01:33:26 +0000
Message-ID: <154832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154832
X-GitHub-Login: llirium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
libjxl-0.6.1 fails to build on i686-based ASUS Eee PC 1000HE

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable lxqt and lightdm in `configuration.nix`
2. `nixos-rebuild switch`

### Expected behavior
compilation succeeds.

### Additional context
Build log was enormous, so the log has been trimmed to show only Failed tests:
[libjxl-0.6.1_build_errors_trimmed.log](https://github.com/NixOS/nixpkgs/files/7859074/libjxl-0.6.1_build_errors_trimmed.log)

### Notify maintainers
@nh2

### Metadata
 - system: `"i686-linux"`
 - host os: `Linux 5.10.90, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre344851.0ecf7d41481"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154832
