From: "Vieta" <94648307+Quanterm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update yandex default.nix
Date: Sun, 13 Aug 2023 11:06:59 +0000
Message-ID: <248902.patch.4bb91950e8a7@nixpkgs.nixlore.dev>
In-Reply-To: <248902@nixpkgs.nixlore.dev>
References: <248902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248902/commits/4bb91950e8a769d28485f8c0fbd8ae67e14a5d94
X-GitHub-Login: yVieta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

version change to 23.7.1.1148-1
---
 .../applications/networking/browsers/yandex-browser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
index f407f601c9ac..cb835dfac32d 100644
--- a/pkgs/applications/networking/browsers/yandex-browser/default.nix
+++ b/pkgs/applications/networking/browsers/yandex-browser/default.nix
@@ -51,7 +51,7 @@
 
 stdenv.mkDerivation rec {
   pname = "yandex-browser";
-  version = "23.7.1.1215-1";
+  version = "23.7.1.1148-1";
 
   src = fetchurl {
     url = "http://repo.yandex.ru/yandex-browser/deb/pool/main/y/${pname}-beta/${pname}-beta_${version}_amd64.deb";
