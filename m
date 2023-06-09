From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tml: 0.6.0 -> 0.6.1
Date: Fri, 09 Jun 2023 14:01:25 +0000
Message-ID: <236853.patch.d6600ec13d10@nixpkgs.nixlore.dev>
In-Reply-To: <236853@nixpkgs.nixlore.dev>
References: <236853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236853/commits/d6600ec13d10ba8ed01643ec68f4746f8b8de2fe
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/liamg/tml/compare/v0.6.0...v0.6.1

Changelog: https://github.com/liamg/tml/releases/tag/v0.6.1
---
 pkgs/tools/text/tml/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/tml/default.nix b/pkgs/tools/text/tml/default.nix
index 839ac8b0ce16..3f1a6477851c 100644
--- a/pkgs/tools/text/tml/default.nix
+++ b/pkgs/tools/text/tml/default.nix
@@ -5,16 +5,16 @@
 
 buildGoModule rec {
   pname = "tml";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "liamg";
     repo = "tml";
     rev = "v${version}";
-    hash = "sha256-92GumJGdbqxhcIj1gdkiamUA4peDG/Ar6GEimj/E7lg=";
+    hash = "sha256-y9iv6s+ShKLxd+SOBQxwvPwuEL1kepJL6ukA4aoV9Z8=";
   };
 
-  vendorHash = "sha256-YsEmxhyDMuvq48vdHFvgsIqbqDZbg8beS0nL7lsaFJ0=";
+  vendorHash = "sha256-CHZS1SpPko8u3tZAYbf+Di882W55X9Q/zd4SmFCRgKM=";
 
   ldflags = [ "-s" "-w" ];
 
