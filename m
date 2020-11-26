From: "mudrii" <mudreac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] remove jlesquembre from mainters list as was requested by jlesquembre
Date: Thu, 26 Nov 2020 10:16:22 +0000
Message-ID: <105010.patch.54488fb30426@nixpkgs.nixlore.dev>
In-Reply-To: <105010@nixpkgs.nixlore.dev>
References: <105010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105010/commits/54488fb30426f6ac0877356681267f26d1edd444
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
index 661a9b266e9e..ccdbf51f03d2 100644
--- a/pkgs/tools/admin/pulumi/default.nix
+++ b/pkgs/tools/admin/pulumi/default.nix
@@ -31,7 +31,6 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [
       ghuntley
       peterromfeldhk
-      jlesquembre
       mudrii
     ];
   };
