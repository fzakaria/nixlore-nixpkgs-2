From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/sca2d/default.nix
Date: Sat, 25 Mar 2023 16:45:20 +0000
Message-ID: <223097.patch.047cb6195d5c@nixpkgs.nixlore.dev>
In-Reply-To: <223097@nixpkgs.nixlore.dev>
References: <223097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223097/commits/047cb6195d5cddbc59a6916ab65b54f302de0554
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sca2d/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/sca2d/default.nix b/pkgs/development/tools/sca2d/default.nix
index dba522014325..eb28e7acb026 100644
--- a/pkgs/development/tools/sca2d/default.nix
+++ b/pkgs/development/tools/sca2d/default.nix
@@ -2,7 +2,6 @@
 , python3
 , fetchFromGitLab
 , fetchFromGitHub
-,
 }:
 let
   python = python3.override {
