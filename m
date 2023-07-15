From: "Ionut Nechita" <ionut_n2001@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-browser: 23.5.1.754-1 -> 23.5.4.682-1
Date: Sat, 15 Jul 2023 16:05:08 +0000
Message-ID: <243676.patch.c040381a2875@nixpkgs.nixlore.dev>
In-Reply-To: <243676@nixpkgs.nixlore.dev>
References: <243676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243676/commits/c040381a28751dc7ab8881dbde23dfdd527a6c84
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Description:
 - yandex-browser-beta is updated to:
   23.5.4.682-1

Change-Id: I826a05fa61bcc77ea7e0c8009f1ae417427a5212
Signed-off-by: Ionut Nechita <ionut_n2001@yahoo.com>
---
 .../networking/browsers/yandex-browser/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
index 6708cf630158..adfb76f485e7 100644
--- a/pkgs/applications/networking/browsers/yandex-browser/default.nix
+++ b/pkgs/applications/networking/browsers/yandex-browser/default.nix
@@ -51,11 +51,11 @@
 
 stdenv.mkDerivation rec {
   pname = "yandex-browser";
-  version = "23.5.1.754-1";
+  version = "23.5.4.682-1";
 
   src = fetchurl {
     url = "http://repo.yandex.ru/yandex-browser/deb/pool/main/y/${pname}-beta/${pname}-beta_${version}_amd64.deb";
-    sha256 = "sha256-ngtwrq8vDEt39Zd5jpBadouN1V8ly03la69M0AUyhGM=";
+    sha256 = "sha256-ZhPX4K9huCO2uyjfUsWEkaspdvUurB7jNfUMqqIFO4U=";
   };
 
   nativeBuildInputs = [
