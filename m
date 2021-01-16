From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] winpdb: no tests
Date: Sat, 16 Jan 2021 15:04:08 +0000
Message-ID: <109539.patch.2471740334bf@nixpkgs.nixlore.dev>
In-Reply-To: <109539@nixpkgs.nixlore.dev>
References: <109539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109539/commits/2471740334bf5300ac0790168cee3f15b88b7616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/winpdb/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/winpdb/default.nix b/pkgs/development/tools/winpdb/default.nix
index 4730ff676d1b..b7eaabe8693f 100644
--- a/pkgs/development/tools/winpdb/default.nix
+++ b/pkgs/development/tools/winpdb/default.nix
@@ -36,6 +36,9 @@ pythonPackages.buildPythonApplication rec {
     cp artwork/winpdb-icon.svg "$out"/share/icons/winpdb.svg
   '';
 
+  # no tests
+  doCheck = false;
+
   meta = with lib; {
     description = "Platform independent Python debugger";
     longDescription = ''
