From: =?utf-8?q?Pawe=C5=82_Kruszewski?= <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/charles/default.nix
Date: Mon, 25 Jan 2021 20:28:37 +0000
Message-ID: <110815.patch.cd5264c66c43@nixpkgs.nixlore.dev>
In-Reply-To: <110815@nixpkgs.nixlore.dev>
References: <110815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110815/commits/cd5264c66c439d8fa42ac31044c783ba68d9def2
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/charles/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
index b566d041e072..5630008e9c7b 100644
--- a/pkgs/applications/networking/charles/default.nix
+++ b/pkgs/applications/networking/charles/default.nix
@@ -1,4 +1,4 @@
-{
+{ lib
 lib
 , stdenv
 , makeWrapper
@@ -70,4 +70,3 @@ in {
     jdk = jdk8.jre;
   });
 }
-
