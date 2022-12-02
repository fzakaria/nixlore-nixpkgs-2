From: "Alyssa Ross" <alyssa.ross@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] augeas: clarify license
Date: Fri, 02 Dec 2022 12:02:55 +0000
Message-ID: <204097.patch.01b5b0e1e1c6@nixpkgs.nixlore.dev>
In-Reply-To: <204097@nixpkgs.nixlore.dev>
References: <204097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204097/commits/01b5b0e1e1c68ab30c0013822589e42d7bc91e60
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Augeas is distributed under the GNU Lesser General Public
> License (LGPL) version 2.1.

https://augeas.net/faq.html
---
 pkgs/tools/system/augeas/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/augeas/default.nix b/pkgs/tools/system/augeas/default.nix
index 3b3d2864d71a..5d9216763915 100644
--- a/pkgs/tools/system/augeas/default.nix
+++ b/pkgs/tools/system/augeas/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Configuration editing tool";
-    license = licenses.lgpl2;
+    license = licenses.lgpl21Only;
     homepage = "http://augeas.net/";
     maintainers = with maintainers; [ offline ];
     platforms = platforms.unix;
