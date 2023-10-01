From: "Alexander Kurkotov" <kurk070ff@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-browser: 23.7.1.1148-1 -> 23.9.1.837-1
Date: Sun, 01 Oct 2023 13:46:56 +0000
Message-ID: <258405.patch.e17c6794a29a@nixpkgs.nixlore.dev>
In-Reply-To: <258405@nixpkgs.nixlore.dev>
References: <258405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258405/commits/e17c6794a29a4bdc1934970ca340995153a150b4
X-GitHub-Login: pin3-free
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/browsers/yandex-browser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
index e7a9f8cf6804..3fada2e58751 100644
--- a/pkgs/applications/networking/browsers/yandex-browser/default.nix
+++ b/pkgs/applications/networking/browsers/yandex-browser/default.nix
@@ -51,7 +51,7 @@
 
 stdenv.mkDerivation rec {
   pname = "yandex-browser";
-  version = "23.7.1.1148-1";
+  version = "23.9.1.837-1";
 
   src = fetchurl {
     url = "http://repo.yandex.ru/yandex-browser/deb/pool/main/y/${pname}-beta/${pname}-beta_${version}_amd64.deb";
