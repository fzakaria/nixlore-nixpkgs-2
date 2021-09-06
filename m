From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] arcan: rename everyone-wrapped to all-wrapped
Date: Mon, 06 Sep 2021 07:48:16 +0000
Message-ID: <136865.patch.30154ecd9518@nixpkgs.nixlore.dev>
In-Reply-To: <136865@nixpkgs.nixlore.dev>
References: <136865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136865/commits/30154ecd9518d645920bfed053f1888d22f2c6f0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An easier and more sensible name for this aglutination.
---
 pkgs/desktops/arcan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/arcan/default.nix b/pkgs/desktops/arcan/default.nix
index 874035c4801e..39d3e489c592 100644
--- a/pkgs/desktops/arcan/default.nix
+++ b/pkgs/desktops/arcan/default.nix
@@ -35,8 +35,8 @@ rec {
 
   # One Expression to SymlinkJoin Them All
 
-  everyone-wrapped = callPackage ./wrapper.nix {
-    name = "everyone-wrapped";
+  all-wrapped = callPackage ./wrapper.nix {
+    name = "all-wrapped";
     appls = [ durden pipeworld ];
   };
 }
