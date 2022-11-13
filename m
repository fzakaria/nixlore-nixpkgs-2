From: "olynch" <olynch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Basic flake-driven nixos system config not working
Date: Sun, 13 Nov 2022 20:37:12 +0000
Message-ID: <201076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201076
X-GitHub-Login: olynch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am working on writing my config as a flake, and I keep running into an error which says pkgs are undefined. I've included an minimum example of a scenario where this happens, but it seems to be triggered by many other things

### Steps To Reproduce
`nix build 'github:olynch/nixos-flake-error#nixosConfigurations.test.config.system.build.toplevel'`

### Expected behavior
I expected to build a minimal config, or at least get to an assertion error about no root filesystem or something.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201076
