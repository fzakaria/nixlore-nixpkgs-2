From: "Milan" <milan@petabyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/django-cacheops/default.nix
Date: Thu, 11 Mar 2021 10:21:20 +0000
Message-ID: <115916.patch.fa72f6c4c498@nixpkgs.nixlore.dev>
In-Reply-To: <115916@nixpkgs.nixlore.dev>
References: <115916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115916/commits/fa72f6c4c4986ab79263c575951f8bf35045e8af
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/django-cacheops/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-cacheops/default.nix b/pkgs/development/python-modules/django-cacheops/default.nix
index a2e5429e3a9e..c9344d3bd010 100644
--- a/pkgs/development/python-modules/django-cacheops/default.nix
+++ b/pkgs/development/python-modules/django-cacheops/default.nix
@@ -5,7 +5,6 @@
 , funcy
 , redis
 , six
-, mock
 }:
 
 buildPythonPackage rec {
