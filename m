From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] miniaudio: 0.11.11 -> 0.11.14
Date: Fri, 31 Mar 2023 21:31:21 +0000
Message-ID: <224134.patch.a6f9bcf863fc@nixpkgs.nixlore.dev>
In-Reply-To: <224134@nixpkgs.nixlore.dev>
References: <224134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224134/commits/a6f9bcf863fc11e68b74cfb58cf1353be6c552d2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mackron/miniaudio/compare/9a7663496fc06f7a9439c752fd7666ca93328c20...0.11.14

Changelog: https://github.com/mackron/miniaudio/blob/9a7663496fc06f7a9439c752fd7666ca93328c20/CHANGES.md
---
 pkgs/development/libraries/miniaudio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/miniaudio/default.nix b/pkgs/development/libraries/miniaudio/default.nix
index b68f90461155..63a76a9752be 100644
--- a/pkgs/development/libraries/miniaudio/default.nix
+++ b/pkgs/development/libraries/miniaudio/default.nix
@@ -4,15 +4,15 @@
 }:
 stdenv.mkDerivation rec {
   pname = "miniaudio";
-  version = "0.11.11";
+  version = "0.11.14";
 
   src = fetchFromGitHub {
     owner = "mackron";
     repo = "miniaudio";
-    rev = "a0dc1037f99a643ff5fad7272cd3d6461f2d63fa";
+    rev = "9a7663496fc06f7a9439c752fd7666ca93328c20";
     # upstream does not maintain tags:
     # https://github.com/mackron/miniaudio/issues/273#issuecomment-783861269
-    hash = "sha256-jOvDZk76hDvZ1RQ9O34kVeW0n95BT9+BE6fNhdekI5s=";
+    hash = "sha256-v/Eo4/CYcpB4tbOoy1gPqk6PUvkQIZNWrweG3l5EcMk=";
   };
 
   installPhase = ''
