From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Second attempt at adding PeerTube package
Date: Wed, 09 Dec 2020 21:50:47 +0000
Message-ID: <106492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106492
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/46987.

So there was an attempt at packaging PeerTube here: https://github.com/NixOS/nixpkgs/pull/84189. I squashed that attempt into a single commit, just in order to preserve its content.

I'm totally new to making Nix packages (been using NixOS as a user for a while), so I've been trying to learn things over the past weekend. It seems that https://github.com/NixOS/nixpkgs/pull/84189 is hand-rolling the building of PeerTube as a Yarn package instead of using the yarn tooling like `mkYarnPackage`.

However, it seems that the yarn tooling is unable to build the yarn package anyway.

I'm looking into what's causing this by making modifications to the yarn tooling.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106492
base-commit: 42a2ad0f44516b8c74b229442a5196c0ca4ea376
