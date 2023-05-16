From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] miniaudio: 0.11.14 -> 0.11.16
Date: Tue, 16 May 2023 05:54:29 +0000
Message-ID: <232155.patch.1a78ea35ed67@nixpkgs.nixlore.dev>
In-Reply-To: <232155@nixpkgs.nixlore.dev>
References: <232155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232155/commits/1a78ea35ed67d33a79c338ee9771308c4a110e88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mackron/miniaudio/compare/0.11.14...0.11.16

Changelog: https://github.com/mackron/miniaudio/blob/0.11.16/CHANGES.md
---
 pkgs/development/libraries/miniaudio/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/miniaudio/default.nix b/pkgs/development/libraries/miniaudio/default.nix
index 63a76a9752be..ba5b60b23c45 100644
--- a/pkgs/development/libraries/miniaudio/default.nix
+++ b/pkgs/development/libraries/miniaudio/default.nix
@@ -4,15 +4,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "miniaudio";
-  version = "0.11.14";
+  version = "0.11.16";
 
   src = fetchFromGitHub {
     owner = "mackron";
     repo = "miniaudio";
-    rev = "9a7663496fc06f7a9439c752fd7666ca93328c20";
-    # upstream does not maintain tags:
-    # https://github.com/mackron/miniaudio/issues/273#issuecomment-783861269
-    hash = "sha256-v/Eo4/CYcpB4tbOoy1gPqk6PUvkQIZNWrweG3l5EcMk=";
+    rev = version;
+    hash = "sha256-POe/dYPJ25RKNGIhaLoqxm9JJ08MrTyHVN4NmaGOdwM=";
   };
 
   installPhase = ''
