From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-argparse: reintroduce
Date: Thu, 08 Oct 2020 00:32:19 +0000
Message-ID: <99989.patch.461d86fc4758@nixpkgs.nixlore.dev>
In-Reply-To: <99989@nixpkgs.nixlore.dev>
References: <99989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99989/commits/461d86fc47581a8c1772946a0dc7b5c5fd6ec5c0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was accidently removed in 6b23dc8f965652ad7d246ae01d95c1d77eac904d

(cherry picked from commit 7621902c12b30438e0aa51892322ae290f2574bf)
---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb25c1a45d97..4d441a59f62e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6639,6 +6639,8 @@ in {
   else
     callPackage ../development/python-modules/sphinx/2.nix { };
 
+  sphinx-argparse = callPackage ../development/python-modules/sphinx-argparse { };
+
   sphinx-jinja = callPackage ../development/python-modules/sphinx-jinja { };
 
   sphinx-navtree = callPackage ../development/python-modules/sphinx-navtree { };
