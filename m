From: "Andreas J" <2890634+Anduh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update homepage link
Date: Mon, 05 Jul 2021 20:46:04 +0000
Message-ID: <129370.patch.108521d40668@nixpkgs.nixlore.dev>
In-Reply-To: <129370@nixpkgs.nixlore.dev>
References: <129370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129370/commits/108521d40668c11cce45ec747b21f26920ca8a02
X-GitHub-Login: Anduh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/boot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/boot/default.nix b/pkgs/development/tools/build-managers/boot/default.nix
index 68a4d5f44eaa..1590906206c1 100644
--- a/pkgs/development/tools/build-managers/boot/default.nix
+++ b/pkgs/development/tools/build-managers/boot/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Build tooling for Clojure";
-    homepage = "https://boot-clj.com/";
+    homepage = "https://boot-clj.github.io/";
     license = licenses.epl10;
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ ragge ];
