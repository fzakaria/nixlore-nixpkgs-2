From: "iliana etaoin" <iliana@buttslol.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] zrok: correct license metadata
Date: Wed, 28 Jun 2023 03:44:37 +0000
Message-ID: <240257.patch.a0d6f51e9861@nixpkgs.nixlore.dev>
In-Reply-To: <240257@nixpkgs.nixlore.dev>
References: <240257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240257/commits/a0d6f51e9861059c67f48fbaffc5044c81824da7
X-GitHub-Login: iliana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openziti/zrok/blob/v0.3.6/LICENSE
---
 pkgs/tools/networking/zrok/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/zrok/default.nix b/pkgs/tools/networking/zrok/default.nix
index 96c4bd89f96d..e76d05c1af13 100644
--- a/pkgs/tools/networking/zrok/default.nix
+++ b/pkgs/tools/networking/zrok/default.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.bandresen ];
     platforms = [ "x86_64-linux" "aarch64-linux" "armv7l-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.apsl20;
+    license = lib.licenses.asl20;
   };
 
 }
