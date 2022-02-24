From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insync-v3: 3.3.5.40925 -> 3.7.1.50307
Date: Thu, 24 Feb 2022 08:13:55 +0000
Message-ID: <161631.patch.c551a8ec8c93@nixpkgs.nixlore.dev>
In-Reply-To: <161631@nixpkgs.nixlore.dev>
References: <161631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161631/commits/c551a8ec8c93c5da6a6b82ac948ef87eea53c736
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/insync/v3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/insync/v3.nix b/pkgs/applications/networking/insync/v3.nix
index 49a5b892111e..adbe53bb3109 100644
--- a/pkgs/applications/networking/insync/v3.nix
+++ b/pkgs/applications/networking/insync/v3.nix
@@ -22,11 +22,11 @@
 
 stdenv.mkDerivation rec {
   pname = "insync";
-  version = "3.3.5.40925";
+  version = "3.7.1.50307";
 
   src = fetchurl {
     url = "http://s.insynchq.com/builds/${pname}_${version}-focal_amd64.deb";
-    sha256 = "sha256-lYlG/8d7teX98F5eDxm4EdBfFs7Sz3Td4kKLC6KZqnQ=";
+    sha256 = "sha256-+cmeSsenXfAtjZ7BiBE0jhW/OTO58wk7Kg+yua3EtoA=";
   };
 
   postPatch = ''
