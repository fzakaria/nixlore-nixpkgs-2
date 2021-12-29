From: "superwhiskers" <whiskerdev@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] musikcube: 0.96.9 -> 0.96.10
Date: Wed, 29 Dec 2021 02:05:33 +0000
Message-ID: <152547.patch.5d7f0034d720@nixpkgs.nixlore.dev>
In-Reply-To: <152547@nixpkgs.nixlore.dev>
References: <152547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152547/commits/5d7f0034d7209227dd69acc57bfb3b244381cbae
X-GitHub-Login: superwhiskers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musikcube/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/musikcube/default.nix b/pkgs/applications/audio/musikcube/default.nix
index 31da6dd49940..bf34e8cbe5bf 100644
--- a/pkgs/applications/audio/musikcube/default.nix
+++ b/pkgs/applications/audio/musikcube/default.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "musikcube";
-  version = "0.96.9";
+  version = "0.96.10";
 
   src = fetchFromGitHub {
     owner = "clangen";
     repo = pname;
     rev = version;
-    sha256 = "sha256-mEDKgjoTeaxCztGSOOgSEgdyhE/+v0Jtq2IxjpOfcg8=";
+    sha256 = "sha256-Aa52pRGq99Pt++aEVZdmVNhhQuBajgfZp39L1AfKvho=";
   };
 
   patches = [
