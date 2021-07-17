From: "Aleksandr Petrosyan" <a-p-petrosyan@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] [yandex-disk] fixed curl path.
Date: Sat, 17 Jul 2021 12:09:59 +0000
Message-ID: <130450.patch.34038cc35fd1@nixpkgs.nixlore.dev>
In-Reply-To: <130450@nixpkgs.nixlore.dev>
References: <130450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130450/commits/34038cc35fd12e056b294bcfcff04c2b39b7bea5
X-GitHub-Login: appetrosyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/yandex-disk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/yandex-disk/default.nix b/pkgs/tools/filesystems/yandex-disk/default.nix
index 0103d65d3c98..e837350abd6f 100644
--- a/pkgs/tools/filesystems/yandex-disk/default.nix
+++ b/pkgs/tools/filesystems/yandex-disk/default.nix
@@ -15,7 +15,7 @@ in
 stdenv.mkDerivation rec {
 
   pname = "yandex-disk";
-  version = "0.1.6.1074-1";
+  version = "0.1.6.1074";
 
   src = fetchurl {
     url = "https://repo.yandex.ru/yandex-disk/rpm/stable/${p.arch}/${pname}-${version}-1.fedora.${p.arch}.rpm";
