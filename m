From: =?utf-8?q?Sigrid_Solveig_Hafl=C3=ADnud=C3=B3ttir?= <sigrid@ftrv.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renoise: 3.3.2 -> 3.4.2
Date: Thu, 03 Aug 2023 22:31:54 +0000
Message-ID: <247041.patch.b5be803404de@nixpkgs.nixlore.dev>
In-Reply-To: <247041@nixpkgs.nixlore.dev>
References: <247041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247041/commits/b5be803404def7f1a076813217c7ee4dfd71fed8
X-GitHub-Login: ftrvxmtrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/renoise/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
index 44dbff6077bc..65a489d0a257 100644
--- a/pkgs/applications/audio/renoise/default.nix
+++ b/pkgs/applications/audio/renoise/default.nix
@@ -12,17 +12,17 @@ in
 
 stdenv.mkDerivation rec {
   pname = "renoise";
-  version = "3.3.2";
+  version = "3.4.2";
 
   src =
     if stdenv.hostPlatform.system == "x86_64-linux" then
         if releasePath == null then
         fetchurl {
           urls = [
-              "https://files.renoise.com/demo/Renoise_${urlVersion version}_Demo_Linux.tar.gz"
-              "https://web.archive.org/web/https://files.renoise.com/demo/Renoise_${urlVersion version}_Demo_Linux.tar.gz"
+              "https://files.renoise.com/demo/Renoise_${urlVersion version}_Demo_Linux_x86_64.tar.gz"
+              "https://web.archive.org/web/https://files.renoise.com/demo/Renoise_${urlVersion version}_Demo_Linux_x86_64.tar.gz"
           ];
-          sha256 = "0d9pnrvs93d4bwbfqxwyr3lg3k6gnzmp81m95gglzwdzczxkw38k";
+          hash = "sha256-qhSVhZmLEJciJdzO34rDQVy2/6UYSB8FljPsi6RaTQU=";
         }
         else
           releasePath
