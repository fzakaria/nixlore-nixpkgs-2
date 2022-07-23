From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grails: mark as sourceProvenance binaryBytecode
Date: Sat, 23 Jul 2022 17:31:21 +0000
Message-ID: <182617.patch.bba36e0154a3@nixpkgs.nixlore.dev>
In-Reply-To: <182617@nixpkgs.nixlore.dev>
References: <182617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182617/commits/bba36e0154a3f32ac284d8ac620d6b9ba84bf040
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/grails/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/web/grails/default.nix b/pkgs/development/web/grails/default.nix
index c1ab63b132aa..4924b42079c0 100644
--- a/pkgs/development/web/grails/default.nix
+++ b/pkgs/development/web/grails/default.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://grails.org/";
     license = licenses.asl20;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
     platforms = platforms.linux;
     maintainers = [ maintainers.bjornfor ];
   };
