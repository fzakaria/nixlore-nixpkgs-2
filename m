From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perlPackages.SQLTranslator: add missing deps
Date: Wed, 04 Aug 2021 14:08:08 +0000
Message-ID: <132664.patch.eb4a65f3157d@nixpkgs.nixlore.dev>
In-Reply-To: <132664@nixpkgs.nixlore.dev>
References: <132664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132664/commits/eb4a65f3157df26777fe715a8b43377a1360e7b9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds missing dependencies for the `sqlt*` scripts provided in
the SQLTranslator package.

(cherry picked from commit d65cee7b07f7dec99472751aa787aa4485d16def)
---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 7b9f074085a4..1248096169cc 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18803,7 +18803,7 @@ let
       sha256 = "096fq62iphmxgcfcayg4i0wf09y1rl1ar6hrcxfqsbrsmkwlzk8a";
     };
     buildInputs = [ FileShareDirInstall JSONMaybeXS TestDifferences TestException XMLWriter YAML ];
-    propagatedBuildInputs = [ CarpClan DBI FileShareDir Moo PackageVariant ParseRecDescent TryTiny ];
+    propagatedBuildInputs = [ CarpClan DBI FileShareDir Moo PackageVariant ParseRecDescent TryTiny GraphViz GD ];
 
     postPatch = ''
       patchShebangs script
