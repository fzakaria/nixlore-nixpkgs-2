From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.gnome-flashback fails on nixos-unstable
Date: Thu, 13 Jul 2023 04:46:11 +0000
Message-ID: <243208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243208
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

See https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.gnome-flashback.x86_64-linux

Sounds like the test failed on `machine.wait_for_x()`.

### Steps To Reproduce

`nix-build -A nixosTests.gnome-flashback`

### Expected behavior

Builds.

### Screenshots

:woman_shrugging: 

### Additional context

Probably caused by something between https://github.com/NixOS/nixpkgs/compare/3c7487575d9445185249a159046cc02ff364bff8...e4a12fdac2a313b18e7f66a097108412b07c5f00 if I read Hydra correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243208
