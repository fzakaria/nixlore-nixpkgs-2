From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/wllvm/default.nix
Date: Sat, 12 Mar 2022 18:21:31 +0000
Message-ID: <163879.patch.047dc62cf385@nixpkgs.nixlore.dev>
In-Reply-To: <163879@nixpkgs.nixlore.dev>
References: <163879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163879/commits/047dc62cf385caeb36c34eb9aca37070e95ac527
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/wllvm/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/wllvm/default.nix b/pkgs/development/tools/wllvm/default.nix
index 67635405755d..0234c936dc15 100644
--- a/pkgs/development/tools/wllvm/default.nix
+++ b/pkgs/development/tools/wllvm/default.nix
@@ -3,7 +3,6 @@
 python3Packages.buildPythonApplication rec {
   version = "1.3.1";
   pname = "wllvm";
-  name = "${pname}-${version}";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
