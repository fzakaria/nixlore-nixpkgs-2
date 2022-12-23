From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] wire-desktop: linux 3.29.3004 -> 3.30.3018
Date: Fri, 23 Dec 2022 16:52:49 +0000
Message-ID: <207434.patch.34bff949c07c@nixpkgs.nixlore.dev>
In-Reply-To: <207434@nixpkgs.nixlore.dev>
References: <207434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207434/commits/34bff949c07cb8d8252cbed474208d2a1d51faf9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e3587c4eb77a55fa68963425edf1c41e63210213)
---
 .../networking/instant-messengers/wire-desktop/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
index 6495f9930eff..315b1d2c5dc3 100644
--- a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
@@ -24,12 +24,12 @@ let
 
   version = {
     x86_64-darwin = "3.29.4490";
-    x86_64-linux = "3.29.3004";
+    x86_64-linux = "3.30.3018";
   }.${system} or throwSystem;
 
   sha256 = {
     x86_64-darwin = "0sz7zgs6gnb9naivdvkvpb1d6xhgh681h8qhgas18xnnp1kk60ad";
-    x86_64-linux = "02cv5xl0yswa23nl6a0yajyc4032wpfyih39vbfang9ig7mc71ai";
+    x86_64-linux = "sha256-46WjFA+E9M7RfTOM/Xoho+9ooToSgQiZaMlcZ3lJvBQ=";
   }.${system} or throwSystem;
 
   meta = with lib; {
@@ -65,7 +65,7 @@ let
 
     src = fetchurl {
       url = "https://wire-app.wire.com/linux/debian/pool/main/"
-      + "Wire-${version}_amd64.deb";
+        + "Wire-${version}_amd64.deb";
       inherit sha256;
     };
 
