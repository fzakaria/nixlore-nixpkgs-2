From: "David Houston" <houstdav000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.wrangler: init
Date: Tue, 13 Sep 2022 13:31:10 +0000
Message-ID: <191069.patch.902e3f83a7b4@nixpkgs.nixlore.dev>
In-Reply-To: <191069@nixpkgs.nixlore.dev>
References: <191069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191069/commits/902e3f83a7b4bd759b626db786c50dd7b5425a6e
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create a package for the latest version of wrangler, and rename the old
one to wrangler_1. The application will not work before Node.js
v16.13.0, so this is added to the meta.

Added it to the top-level as well.

Signed-off-by: David Houston <houstdav000@gmail.com>
---
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 5456 ++++++++++-------
 pkgs/development/node-packages/overrides.nix  |   10 +
 pkgs/development/tools/wrangler/default.nix   |   32 -
 pkgs/development/tools/wrangler_1/default.nix |   32 +
 pkgs/top-level/all-packages.nix               |    4 +-
 6 files changed, 3149 insertions(+), 2386 deletions(-)
 delete mode 100644 pkgs/development/tools/wrangler/default.nix
 create mode 100644 pkgs/development/tools/wrangler_1/default.nix

[nixlore: this patch is 501319 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
diff --git a/pkgs/development/tools/wrangler/default.nix b/pkgs/development/tools/wrangler/default.nix
diff --git a/pkgs/development/tools/wrangler_1/default.nix b/pkgs/development/tools/wrangler_1/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/902e3f83a7b4bd759b626db786c50dd7b5425a6e.patch
