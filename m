From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age: 1.0.0-beta4 -> 1.0.0-beta5
Date: Mon, 21 Sep 2020 03:33:34 +0000
Message-ID: <98366.patch.a0438095a457@nixpkgs.nixlore.dev>
In-Reply-To: <98366@nixpkgs.nixlore.dev>
References: <98366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98366/commits/a0438095a45785e938f2a146e55fd85f22b47107
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/FiloSottile/age/releases/tag/v1.0.0-beta5
---
 pkgs/tools/security/age/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/security/age/default.nix b/pkgs/tools/security/age/default.nix
index 8a6d008551e8..4eb88211d6d0 100644
--- a/pkgs/tools/security/age/default.nix
+++ b/pkgs/tools/security/age/default.nix
@@ -2,21 +2,14 @@
 
 buildGoModule rec {
   pname = "age";
-  version = "1.0.0-beta4";
+  version = "1.0.0-beta5";
   vendorSha256 = "0km7a2826j3fk2nrkmgc990chrkcfz006wfw14yilsa4p2hmfl7m";
 
-  doCheck = false;
-
-  subPackages = [
-    "cmd/age"
-    "cmd/age-keygen"
-  ];
-
   src = fetchFromGitHub {
     owner = "FiloSottile";
     repo = "age";
     rev = "v${version}";
-    sha256 = "0pp6zn4rdypyxn1md9ppisiwiapkfkbh08rzfl3qwn0998wx6gnb";
+    sha256 = "1hdbxd359z8zvnz7h8c4pa16nc7r8db36lx3gpks38lpi0r8hzqk";
   };
 
   meta = with lib; {
