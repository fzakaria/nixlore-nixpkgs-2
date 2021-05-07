From: "Bryan A. S" <bryanasdev000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ferdi: Update license to asl20
Date: Fri, 07 May 2021 12:57:09 +0000
Message-ID: <122025.patch.ee2cf16385ee@nixpkgs.nixlore.dev>
In-Reply-To: <122025@nixpkgs.nixlore.dev>
References: <122025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122025/commits/ee2cf16385eee10ea27bbc2b57cadfe036027a1e
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Bryan A. S <bryanasdev000@gmail.com>
---
 .../networking/instant-messengers/ferdi/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/ferdi/default.nix b/pkgs/applications/networking/instant-messengers/ferdi/default.nix
index da3d7ebb25f0..c57b58eea0d8 100644
--- a/pkgs/applications/networking/instant-messengers/ferdi/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ferdi/default.nix
@@ -11,7 +11,7 @@ mkFranzDerivation rec {
   meta = with lib; {
     description = "Combine your favorite messaging services into one application";
     homepage = "https://getferdi.com/";
-    license = licenses.free;
+    license = licenses.asl20;
     maintainers = [ maintainers.davidtwco ];
     platforms = [ "x86_64-linux" ];
     hydraPlatforms = [ ];
