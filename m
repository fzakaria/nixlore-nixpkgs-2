From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] blueman: 2.3.2 -> 2.3.4
Date: Mon, 24 Oct 2022 11:35:40 +0000
Message-ID: <197530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197530
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://github.com/blueman-project/blueman/compare/2.3.2...2.3.4

Finally no more [duplicate tray icon](https://github.com/blueman-project/blueman/issues/1870) in cinnamon!

https://user-images.githubusercontent.com/20080233/197519958-3dc992c8-2b47-4fdb-8d5e-ce6eda3d184b.png

The patch in https://github.com/NixOS/nixpkgs/commit/6b98d70f61219e32efbab3e6658608b286fc5756 has been removed a while (?) ago so let's drop autoreconfHook.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/197530
base-commit: ebb0fadcf885e2b98fb56a1a3a0247d30f2da41f
