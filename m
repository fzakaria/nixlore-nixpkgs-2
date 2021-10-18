From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/tools/misc/barman/default.nix
Date: Mon, 18 Oct 2021 15:54:14 +0000
Message-ID: <142098.patch.08d0011f0b3c@nixpkgs.nixlore.dev>
In-Reply-To: <142098@nixpkgs.nixlore.dev>
References: <142098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142098/commits/08d0011f0b3cd37ee10ebaed841c5ba253357a70
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/barman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/barman/default.nix b/pkgs/tools/misc/barman/default.nix
index 1df6e03a3305..048fbeba6ffb 100644
--- a/pkgs/tools/misc/barman/default.nix
+++ b/pkgs/tools/misc/barman/default.nix
@@ -2,7 +2,7 @@
 , lib
 , python3Packages
 }:
-pythonPackages.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "barman";
   version = "2.15";
 
