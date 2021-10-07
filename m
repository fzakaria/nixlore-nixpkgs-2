From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Review fixes
Date: Thu, 07 Oct 2021 09:24:32 +0000
Message-ID: <140847.patch.0272213b15eb@nixpkgs.nixlore.dev>
In-Reply-To: <140847@nixpkgs.nixlore.dev>
References: <140847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140847/commits/0272213b15eb056a64dfd060ce814265a2b360dc
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/time-ghc-modules/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/time-ghc-modules/default.nix b/pkgs/development/tools/time-ghc-modules/default.nix
index 0a5aac6d51ab..0c86a668554e 100644
--- a/pkgs/development/tools/time-ghc-modules/default.nix
+++ b/pkgs/development/tools/time-ghc-modules/default.nix
@@ -17,8 +17,7 @@ stdenv.mkDerivation rec {
     owner = "codedownio";
     repo = "time-ghc-modules";
     rev = version;
-    sha256 = "sha256:1fa1lz0r8s8q664z4303y3b9jqa6d7wv53bnh7pifj0fm45xqznp";
-    fetchSubmodules = true;
+    sha256 = "1fa1lz0r8s8q664z4303y3b9jqa6d7wv53bnh7pifj0fm45xqznp";
   };
 
   nativeBuildInputs = [makeWrapper];
