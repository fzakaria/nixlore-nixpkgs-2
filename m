From: "Alyssa Ross" <alyssa.ross@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] augeas: use HTTPS for homepage
Date: Fri, 02 Dec 2022 12:02:56 +0000
Message-ID: <204097.patch.8355dbfd0bf6@nixpkgs.nixlore.dev>
In-Reply-To: <204097@nixpkgs.nixlore.dev>
References: <204097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204097/commits/8355dbfd0bf6a166e32bea8efa3b6a4f31a7c23d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/augeas/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/augeas/default.nix b/pkgs/tools/system/augeas/default.nix
index 5d9216763915..b8991634c0d5 100644
--- a/pkgs/tools/system/augeas/default.nix
+++ b/pkgs/tools/system/augeas/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Configuration editing tool";
     license = licenses.lgpl21Only;
-    homepage = "http://augeas.net/";
+    homepage = "https://augeas.net/";
     maintainers = with maintainers; [ offline ];
     platforms = platforms.unix;
   };
