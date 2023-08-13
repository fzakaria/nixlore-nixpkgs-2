From: "Thanh-Viet Nguyen" <topologicrose@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] yandex-browser version update
Date: Sun, 13 Aug 2023 11:06:56 +0000
Message-ID: <248902.patch.4802ee2310ad@nixpkgs.nixlore.dev>
In-Reply-To: <248902@nixpkgs.nixlore.dev>
References: <248902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248902/commits/4802ee2310ad4604575cfc3b50e245175acce5ec
X-GitHub-Login: yVieta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/yandex-browser/default.nix           | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
index adfb76f485e7..25a36ea5631c 100644
--- a/pkgs/applications/networking/browsers/yandex-browser/default.nix
+++ b/pkgs/applications/networking/browsers/yandex-browser/default.nix
@@ -51,11 +51,12 @@
 
 stdenv.mkDerivation rec {
   pname = "yandex-browser";
-  version = "23.5.4.682-1";
+  version = "23.7.1.1215-1";
 
   src = fetchurl {
     url = "http://repo.yandex.ru/yandex-browser/deb/pool/main/y/${pname}-beta/${pname}-beta_${version}_amd64.deb";
-    sha256 = "sha256-ZhPX4K9huCO2uyjfUsWEkaspdvUurB7jNfUMqqIFO4U=";
+    sha256 = "sha256-0bnfgpqk9pq9pwkh0nnvv2i87iwj50jw8f1974m7gc97cd7yx5j8";
+  
   };
 
   nativeBuildInputs = [
