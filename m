From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] style(jinja2-git): rename the expression
Date: Thu, 19 Aug 2021 21:58:43 +0000
Message-ID: <134889.patch.67e9a1311511@nixpkgs.nixlore.dev>
In-Reply-To: <134889@nixpkgs.nixlore.dev>
References: <134889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134889/commits/67e9a1311511be52813e0c0c394e8c8c0add1435
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f8a283aa553..9c80d7ea9df5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3730,7 +3730,7 @@ in {
 
   jinja2 = callPackage ../development/python-modules/jinja2 { };
 
-  jinja2_git = callPackage ../development/python-modules/jinja2_git { };
+  jinja2-git = callPackage ../development/python-modules/jinja2-git { };
 
   jinja2_pluralize = callPackage ../development/python-modules/jinja2_pluralize { };
 
