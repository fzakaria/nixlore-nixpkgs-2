From: "vulcoes" <alan.gr993@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fix syntax error in all-packages.nix
Date: Wed, 24 Jun 2020 17:59:31 +0000
Message-ID: <91428.patch.7c8928b853f7@nixpkgs.nixlore.dev>
In-Reply-To: <91428@nixpkgs.nixlore.dev>
References: <91428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91428/commits/7c8928b853f7dcd01105d8abe18255a5a3675301
X-GitHub-Login: vulcoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 845442a365c6..44691d78965f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7254,7 +7254,7 @@ in
 
   udptunnel = callPackage ../tools/networking/udptunnel { };
 
-  ufetch-nixos = callPackage = ../tools/misc/ufetch-nixos { };
+  ufetch-nixos = callPackage ../tools/misc/ufetch-nixos { };
 
   ufraw = callPackage ../applications/graphics/ufraw {
     stdenv = gcc6Stdenv; # doesn't build with gcc7
