From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swm: init at 0.4.0-alpha1
Date: Mon, 03 Aug 2020 04:38:28 +0000
Message-ID: <94588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94588
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious, how do we feel about adding packages to nixpkgs where the derivation is defined in the source package? My swm package defines its own derivation, and it feels like a waste to copy/paste the derivation over here: https://github.com/kalbasit/swm/blob/master/default.nix

cc @Mic92 @c00w @zowoq

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94588
base-commit: 7f0a9a4adbec6702873b74d845cf71bf1fefc73d
