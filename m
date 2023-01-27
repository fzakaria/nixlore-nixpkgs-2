From: "samrose" <samuel.rose@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/top-level/python-packages.nix
Date: Fri, 27 Jan 2023 02:38:00 +0000
Message-ID: <212882.patch.fa692d3b9e8a@nixpkgs.nixlore.dev>
In-Reply-To: <212882@nixpkgs.nixlore.dev>
References: <212882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212882/commits/fa692d3b9e8a1983db422b1801a6fde65942ff63
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 914c3a07fb44..7922019e7462 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8769,7 +8769,7 @@ self: super: with self; {
   pysigset = callPackage ../development/python-modules/pysigset { };
 
   pysimdjson = callPackage ../development/python-modules/pysimdjson { };
-  
+ 
   pysimplegui = callPackage ../development/python-modules/pysimplegui { };
 
   pysingleton = callPackage ../development/python-modules/pysingleton { };
