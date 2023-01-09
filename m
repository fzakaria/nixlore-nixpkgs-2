From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install ignores custom substituters
Date: Mon, 09 Jan 2023 03:40:53 +0000
Message-ID: <209819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209819
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When defining additional substituters in configuration.nix during NixOS installation, they are not used and packages that are in substituter get rebuilt locally.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start the NixOS installation process
2. Define custom substituters in configuration.nix, e.g. like in https://git.m-labs.hk/M-Labs/defenestrate/
3. nixos-install

### Expected behavior
The custom substituter gets used to avoid local builds.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209819
