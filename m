From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/modules: Small optimization
Date: Thu, 06 May 2021 03:03:03 +0000
Message-ID: <121875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121875
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Just a small optimization I noticed while passing by the code

###### Things done

- [x] Checked evaluation usage with `NIX_SHOW_STATS=1 nix-instantiate nixos --arg configuration ./config.nix -A system`. Many numbers went down. The only increase comes from a tiny bit more envs, but that's more than canceled out by the savings.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121875
base-commit: a4026fb952f56243e0fe280a5ab6fc3263c7494f
