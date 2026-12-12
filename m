From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open62541: 1.4.22 -> 1.4.23
Date: Sat, 12 Dec 2026 19:42:24 +0000
Message-ID: <601495.patch.e5a701488132@nixpkgs.nixlore.dev>
In-Reply-To: <601495@nixpkgs.nixlore.dev>
References: <601495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601495/commits/e5a7014881322c8777a1ebac3a0a0b65842e388a
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/open62541/open62541/releases/tag/v1.4.23
---
 pkgs/by-name/op/open62541/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/open62541/package.nix b/pkgs/by-name/op/open62541/package.nix
index 5ab2f58faebc..4faf9667eef7 100644
--- a/pkgs/by-name/op/open62541/package.nix
+++ b/pkgs/by-name/op/open62541/package.nix
@@ -33,13 +33,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "open62541";
-  version = "1.4.22";
+  version = "1.4.23";
 
   src = fetchFromGitHub {
     owner = "open62541";
     repo = "open62541";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-iOrLLCWpXbUfixxAPMm+J3Nu5Crgy4XAB27Izkhj+tI=";
+    hash = "sha256-n7hpqciGbqxWorUGmVuxxAM5+A4hnmCeIgjI894shkc=";
     fetchSubmodules = true;
   };
 
