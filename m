From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/applications/office/semantik/default.nix
Date: Wed, 19 Aug 2020 20:03:23 +0000
Message-ID: <95818.patch.a2cf5713dcdb@nixpkgs.nixlore.dev>
In-Reply-To: <95818@nixpkgs.nixlore.dev>
References: <95818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95818/commits/a2cf5713dcdbcb347358b2acb0e3e4dcd4f47ca2
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/semantik/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/semantik/default.nix b/pkgs/applications/office/semantik/default.nix
index b35ff05db0d9..a65ae5e46876 100644
--- a/pkgs/applications/office/semantik/default.nix
+++ b/pkgs/applications/office/semantik/default.nix
@@ -22,8 +22,8 @@
 , sonnet
 , kdelibs4support
 }:
-mkDerivation rec {
 
+mkDerivation rec {
   pname = "semantik";
   version = "1.2.5";
 
