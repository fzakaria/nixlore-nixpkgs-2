From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/tools/security/gopass/git-credential.nix
Date: Fri, 26 Feb 2021 11:36:22 +0000
Message-ID: <114457.patch.9ff230162f48@nixpkgs.nixlore.dev>
In-Reply-To: <114457@nixpkgs.nixlore.dev>
References: <114457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114457/commits/9ff230162f489aa8cdf7e5622b3f1a65f0574467
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/git-credential.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/gopass/git-credential.nix b/pkgs/tools/security/gopass/git-credential.nix
index f4eceac329dc..00bc65fb1b4e 100644
--- a/pkgs/tools/security/gopass/git-credential.nix
+++ b/pkgs/tools/security/gopass/git-credential.nix
@@ -21,7 +21,7 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
-  nativeBuildInputs = [ installShellFiles makeWrapper ];
+  nativeBuildInputs = [ makeWrapper ];
 
   preBuild = ''
     buildFlagsArray+=(
