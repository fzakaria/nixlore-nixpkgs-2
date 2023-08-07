From: "Christopher Crouse" <mail@amz-x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] onlyoffice-documentserver: 7.4.0 -> 7.4.1
Date: Mon, 07 Aug 2023 16:52:47 +0000
Message-ID: <247769.patch.0ab283cbcd3a@nixpkgs.nixlore.dev>
In-Reply-To: <247769@nixpkgs.nixlore.dev>
References: <247769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247769/commits/0ab283cbcd3a620060dcf3b8126ff123adeae2c5
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/onlyoffice-documentserver/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/onlyoffice-documentserver/default.nix b/pkgs/servers/onlyoffice-documentserver/default.nix
index b7de40ce6261..0b6aaf32ca2d 100644
--- a/pkgs/servers/onlyoffice-documentserver/default.nix
+++ b/pkgs/servers/onlyoffice-documentserver/default.nix
@@ -12,18 +12,18 @@
 }:
 
 let
-  version = "7.4.0";
+  version = "7.4.1";
   tag = lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version));
   dist = {
     x86_64-linux = rec {
       archSuffix = "amd64";
       url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${tag}/onlyoffice-documentserver_${archSuffix}.deb";
-      hash = "sha256-FL09EXxQlUZuJMMHYu9tSOH8ARPgzoqAKmQYV6225PU=";
+      hash = "sha256-60S8M1Y9BxuMxXGxEaxW82Va5lSnZZPfQnPq2ivTXdU=";
     };
     aarch64-linux = rec {
       archSuffix = "arm64";
       url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${tag}/onlyoffice-documentserver_${archSuffix}.deb";
-      hash = "sha256-JHDdwLAfrH+hKF0c1UqcjwxTdeYFjWVEjzjG8HTcqaA=";
+      hash = "sha256-z2Mp9q+KLpQLG3tVUZaD3jMYoRAXoq7s5wUhNnckTDg=";
     };
   };
   # var/www/onlyoffice/documentserver/server/DocService/docservice
