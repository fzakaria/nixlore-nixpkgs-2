From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-daemon module: fix mandatoryFeatures in nix.buildMachines
Date: Wed, 28 Sep 2022 21:38:20 +0000
Message-ID: <193404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193404
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes a bug in nix-daemon service module that generates a bogus /etc/nix/machines files. 
This bug also breaks hydra when remote builders are employed.

@grahamc better late than never, sry for the late delivery, been swamped.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/193404
base-commit: b247187fed4c1627afd42841447495e36d89802b
