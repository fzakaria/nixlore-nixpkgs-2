From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python310Packages.xapp: fix update script
Date: Fri, 23 Jun 2023 09:40:31 +0000
Message-ID: <239327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239327
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tags like master.mint21 are mutable and should be ignored.

###### Description of changes

Closes #239266

###### Things done

- [x] nix-shell maintainers/scripts/update.nix --argstr package python310Packages.xapp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/239327
base-commit: 35480b65f46c942e5ed2ed6ed023432ee2347b1b
