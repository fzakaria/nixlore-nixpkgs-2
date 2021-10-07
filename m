From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [21.05] wordpress: 5.7.2 -> 5.7.3
Date: Thu, 07 Oct 2021 15:10:34 +0000
Message-ID: <140863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140863
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Security updates: https://wordpress.org/support/wordpress-version/version-5-7-3/

https://github.com/NixOS/nixpkgs/pull/135966 would contain the update script as I just saw this by chance in vulnix.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140863
base-commit: ab54145047cc1ed52d6852c8d8bad017fd5b7dbe
