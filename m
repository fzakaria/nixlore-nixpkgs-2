From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simdjson: 5.1.1 -> 5.4.1
Date: Sun, 13 Dec 2026 11:47:57 +0000
Message-ID: <601811.patch.2641820cb2d1@nixpkgs.nixlore.dev>
In-Reply-To: <601811@nixpkgs.nixlore.dev>
References: <601811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601811/commits/2641820cb2d178a04a1a3736d1c65ffd91a146ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simdjson/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simdjson/package.nix b/pkgs/by-name/si/simdjson/package.nix
index 569545bdfe3c..6dfc23c0afc0 100644
--- a/pkgs/by-name/si/simdjson/package.nix
+++ b/pkgs/by-name/si/simdjson/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "simdjson";
-  version = "5.1.1";
+  version = "5.4.1";
 
   src = fetchFromGitHub {
     owner = "simdjson";
     repo = "simdjson";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w9vhyjCjm4A094DbiIsWlUx8YajQGXGgNPCYsOOe1Bc=";
+    hash = "sha256-Z147rvuVhUnmnSUegib+3bVK4ph+JN4R5dv69MU1hlo=";
   };
 
   outputs = [
