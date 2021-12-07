From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/29] rPackages.x13binary: remove double occurance in broken list
Date: Tue, 07 Dec 2021 07:56:29 +0000
Message-ID: <149281.patch.bd49665b8f54@nixpkgs.nixlore.dev>
In-Reply-To: <149281@nixpkgs.nixlore.dev>
References: <149281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149281/commits/bd49665b8f540c3db914af61c492de49e61fbeab
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 32ee4eba25a6..c5b470a0f27b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -898,7 +898,6 @@ let
   brokenPackages = [
     "av"
     "NetLogoR"
-    "x13binary"
     "valse"
     "HierO"
     "HIBAG"
