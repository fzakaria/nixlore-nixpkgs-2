From: "lom" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ArchiSteamFarm.ui: use buildNpmPackage
Date: Sun, 07 May 2023 18:30:42 +0000
Message-ID: <230560.patch.ea1cef8c0015@nixpkgs.nixlore.dev>
In-Reply-To: <230560@nixpkgs.nixlore.dev>
References: <230560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230560/commits/ea1cef8c0015eeda3f64e7c06ea719e8ee762b1e
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/asf.nix          |    2 +-
 .../misc/ArchiSteamFarm/web-ui/default.nix    |   27 +-
 .../web-ui/node-composition.nix               |   17 -
 .../ArchiSteamFarm/web-ui/node-packages.nix   | 7428 -----------------
 4 files changed, 11 insertions(+), 7463 deletions(-)
 delete mode 100644 pkgs/applications/misc/ArchiSteamFarm/web-ui/node-composition.nix
 delete mode 100644 pkgs/applications/misc/ArchiSteamFarm/web-ui/node-packages.nix

[nixlore: this patch is 307270 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
diff --git a/pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix b/pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix
diff --git a/pkgs/applications/misc/ArchiSteamFarm/web-ui/node-composition.nix b/pkgs/applications/misc/ArchiSteamFarm/web-ui/node-composition.nix
diff --git a/pkgs/applications/misc/ArchiSteamFarm/web-ui/node-packages.nix b/pkgs/applications/misc/ArchiSteamFarm/web-ui/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ea1cef8c0015eeda3f64e7c06ea719e8ee762b1e.patch
