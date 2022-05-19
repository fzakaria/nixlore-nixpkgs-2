From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/35] sourcehut.buildsrht: 0.80.0 -> 0.81.0
Date: Thu, 19 May 2022 22:21:40 +0000
Message-ID: <173678.patch.d5f367782569@nixpkgs.nixlore.dev>
In-Reply-To: <173678@nixpkgs.nixlore.dev>
References: <173678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173678/commits/d5f367782569e3251ecd4f389c29db9b21dc7d0e
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/sourcehut/builds.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/sourcehut/builds.nix b/pkgs/applications/version-management/sourcehut/builds.nix
index f951af1763a2..b8f9a0f1522a 100644
--- a/pkgs/applications/version-management/sourcehut/builds.nix
+++ b/pkgs/applications/version-management/sourcehut/builds.nix
@@ -12,13 +12,13 @@
 , unzip
 }:
 let
-  version = "0.80.0";
+  version = "0.81.0";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "builds.sr.ht";
     rev = version;
-    sha256 = "sha256-SzA9bOXiXULRD4Eq9xBbbmMUpXT8egOtooZFF4p79ms=";
+    sha256 = "sha256-oUSzanRFZ2dQTgm/VuNhqUaUAPq7ffxR7OtBKtE61DE=";
   };
 
   buildsrht-api = buildGoModule ({
