From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gamescope: rename libseat to seatd
Date: Thu, 11 Aug 2022 12:45:28 +0000
Message-ID: <186100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186100
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait. Still trying to understand this.

* gamescope: rename libseat to seatd

Fixing downstream breakage revealed at #186086

> `error: Function called without required argument "libseat" at /home/intj/.cache/nixpkgs-review/pr-186086 /nixpkgs/pkgs/applications/window-managers/gamescope/default.nix:18, did you mean "libXext", "libjcat" or "libnet"?
> (use '--show-trace' to show detailed location information)`


Note: That PR targets staging and not master. Which the alias has been removed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/186100
base-commit: 3e8df115155d4044df156a1e3f358e5b742a7875
