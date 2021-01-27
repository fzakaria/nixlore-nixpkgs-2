From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nb: Drop bookmark alias
Date: Wed, 27 Jan 2021 21:35:52 +0000
Message-ID: <110962.patch.e04d8ab2f977@nixpkgs.nixlore.dev>
In-Reply-To: <110962@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962/commits/e04d8ab2f977488be8b39a233dbb046ad80a29ed
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nb/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/nb/default.nix b/pkgs/tools/misc/nb/default.nix
index 4b1e6a63da2c..2d868f1faaa2 100644
--- a/pkgs/tools/misc/nb/default.nix
+++ b/pkgs/tools/misc/nb/default.nix
@@ -17,7 +17,6 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out/bin/
     mv nb $out/bin/
-    mv bin/bookmark $out/bin/
     
     runHook postInstall
   '';
