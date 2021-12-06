From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nodePackages: move to nodejs-14_x
Date: Mon, 06 Dec 2021 20:14:07 +0000
Message-ID: <149120.patch.621163d80af1@nixpkgs.nixlore.dev>
In-Reply-To: <149120@nixpkgs.nixlore.dev>
References: <149120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149120/commits/621163d80af115939c05451e0fd3095015b8f74f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NodeJS 12.x will not be supported when we release 22.05.

https://nodejs.org/en/about/releases/
---
 .../development/node-packages/composition.nix |    2 +-
 pkgs/development/node-packages/generate.sh    |    2 +-
 .../node-packages/node-packages.nix           | 3278 +++++++----------
 3 files changed, 1318 insertions(+), 1964 deletions(-)

[nixlore: this patch is 294551 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/621163d80af115939c05451e0fd3095015b8f74f.patch
