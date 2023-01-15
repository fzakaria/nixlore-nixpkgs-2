From: "Sebastiaan-Alvarez-Rodriguez" <sebastiaanalva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Removed leftovers
Date: Sun, 15 Jan 2023 00:17:11 +0000
Message-ID: <210794.patch.8fe7c3d32843@nixpkgs.nixlore.dev>
In-Reply-To: <210794@nixpkgs.nixlore.dev>
References: <210794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210794/commits/8fe7c3d32843fcdca924639ee4116a79f6e73e15
X-GitHub-Login: Sebastiaan-Alvarez-Rodriguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9f91890218c9..9f127a0b0e22 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2541,8 +2541,6 @@ self: super: with self; {
 
   django-filter = callPackage ../development/python-modules/django-filter { };
 
-  django-fobi = callPackage ../development/python-modules/django-fobi { };
-
   django-formtools = callPackage ../development/python-modules/django-formtools { };
 
   django-graphiql-debug-toolbar = callPackage ../development/python-modules/django-graphiql-debug-toolbar { };
