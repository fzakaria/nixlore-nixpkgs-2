From: "alyaeanyx" <alexandra.hollmeier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] friture: remove fetchpatch from inputs
Date: Wed, 16 Mar 2022 19:07:11 +0000
Message-ID: <164475.patch.4c1724870501@nixpkgs.nixlore.dev>
In-Reply-To: <164475@nixpkgs.nixlore.dev>
References: <164475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164475/commits/4c17248705019c188057930c03f07b13e1fb2d50
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/friture/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/friture/default.nix b/pkgs/applications/audio/friture/default.nix
index 5beece9fcd47..bb92af2dd5c5 100644
--- a/pkgs/applications/audio/friture/default.nix
+++ b/pkgs/applications/audio/friture/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, fetchpatch, python3Packages, wrapQtAppsHook }:
+{ lib, fetchFromGitHub, python3Packages, wrapQtAppsHook }:
 
 let
   py = python3Packages;
