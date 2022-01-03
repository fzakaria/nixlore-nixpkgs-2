From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/42] chickenPackages_5.egg2nix.src: fix sha
Date: Mon, 03 Jan 2022 20:17:05 +0000
Message-ID: <153386.patch.cfa6be813a24@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386/commits/cfa6be813a248e81b78d0566c73e5b2d38178d4a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/egg2nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chicken/5/egg2nix.nix b/pkgs/development/compilers/chicken/5/egg2nix.nix
index 62b634eb6370..23d5fcdc389b 100644
--- a/pkgs/development/compilers/chicken/5/egg2nix.nix
+++ b/pkgs/development/compilers/chicken/5/egg2nix.nix
@@ -11,7 +11,7 @@ eggDerivation {
     owner = "corngood";
     repo = "egg2nix";
     rev = "chicken-5";
-    sha256 = "1vfnhbcnyakywgjafhs0k5kpsdnrinzvdjxpz3fkwas1jsvxq3d1";
+    sha256 = "sha256-genJLplGZVND5lJ9bcsj74oeeMm/5WPCoxlkyg2v7t8=";
   };
 
   name = "egg2nix-${version}";
