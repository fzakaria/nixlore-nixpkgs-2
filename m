From: "Sascha Grunert" <sgrunert@suse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libseccomp: enable static library build
Date: Fri, 28 Aug 2020 19:05:23 +0000
Message-ID: <96556.patch.384e7aed3a2e@nixpkgs.nixlore.dev>
In-Reply-To: <96556@nixpkgs.nixlore.dev>
References: <96556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96556/commits/384e7aed3a2eae469ca4e007e6e556c1c5800f85
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sascha Grunert <sgrunert@suse.com>
---
 pkgs/development/libraries/libseccomp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libseccomp/default.nix b/pkgs/development/libraries/libseccomp/default.nix
index ebaf43e76814..ad5fc0eb5b1e 100644
--- a/pkgs/development/libraries/libseccomp/default.nix
+++ b/pkgs/development/libraries/libseccomp/default.nix
@@ -10,6 +10,7 @@ stdenv.mkDerivation rec {
   };
 
   outputs = [ "out" "lib" "dev" "man" ];
+  dontDisableStatic = true;
 
   buildInputs = [ getopt makeWrapper gperf ];
 
