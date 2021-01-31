From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Agda packages are incompatible with -Werror
Date: Sun, 31 Jan 2021 12:41:00 +0000
Message-ID: <111460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111460
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Agda packages will not work with the -Werror flag

**To Reproduce**
Steps to reproduce the behavior:
1. Create a file that imports some library module
2. Run that file with `agda -Werror`

**Expected behavior**
Should typecheck

**Additional context**
This happens because agda requires a rebuild of interface files when this option is set on/off. Upstream issue: https://github.com/agda/agda/issues/5151

**Notify maintainers**
@turion 

**Metadata**
- system: `"x86_64-linux"`
- host os: `Linux 5.4.91, NixOS, 21.03.20210121.f217c0e (Okapi)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
- channels(root): `"emacs, home-manager, master, nixos-21.03pre263901.68398d2dd50, nixpkgs-wayland"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111460
