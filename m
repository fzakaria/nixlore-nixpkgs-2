From: "Alyssa Ross" <alyssa.ross@unikie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] augeas: use HTTPS for homepage
Date: Sun, 22 Jan 2023 18:26:30 +0000
Message-ID: <212149.patch.6a0e46429b6a@nixpkgs.nixlore.dev>
In-Reply-To: <212149@nixpkgs.nixlore.dev>
References: <212149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212149/commits/6a0e46429b6aa3cdb0dd063b4fcade9e3a68a6d8
X-GitHub-Login: shashurup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8355dbfd0bf6a166e32bea8efa3b6a4f31a7c23d)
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
