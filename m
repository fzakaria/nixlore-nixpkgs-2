From: "Nikita Uvarov" <uv.nikita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_webex:_42.10.0.23251_=E2=86=92_42.11.0.23674?=
Date: Thu, 22 Sep 2022 11:08:31 +0000
Message-ID: <192420.patch.94dc43ac7443@nixpkgs.nixlore.dev>
In-Reply-To: <192420@nixpkgs.nixlore.dev>
References: <192420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192420/commits/94dc43ac7443e36360ebdaaefb8475e2b087e011
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/webex/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/webex/default.nix b/pkgs/applications/networking/instant-messengers/webex/default.nix
index 253c16b12e5d..13baf65a9e6a 100644
--- a/pkgs/applications/networking/instant-messengers/webex/default.nix
+++ b/pkgs/applications/networking/instant-messengers/webex/default.nix
@@ -54,11 +54,11 @@
 
 stdenv.mkDerivation rec {
   pname = "webex";
-  version = "42.10.0.23251";
+  version = "42.11.0.23674";
 
   src = fetchurl {
-    url = "https://binaries.webex.com/WebexDesktop-Ubuntu-Blue/20220815132636/Webex_ubuntu.7z";
-    sha256 = "a30002585194a7cb01985184031ca6250f4f648590715376aa6f164bce8ed898";
+    url = "https://binaries.webex.com/WebexDesktop-Ubuntu-Blue/20220922033445/Webex_ubuntu.7z";
+    sha256 = "d8ffe284340ed69ee140979894eaaf6617bc6155c24884afe3092bd7ad7b9269";
   };
 
   buildInputs = [
