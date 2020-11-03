From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salt: 2019.2.4 -> 2019.2.7
Date: Tue, 03 Nov 2020 18:25:29 +0000
Message-ID: <102646.patch.34883479d7e3@nixpkgs.nixlore.dev>
In-Reply-To: <102646@nixpkgs.nixlore.dev>
References: <102646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102646/commits/34883479d7e3a3fb56b6bb708b56e3c1143a8dfa
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: CVE-2020-16846, CVE-2020-17490, CVE-2020-25592
---
 pkgs/tools/admin/salt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
index 07c9df549bf2..516265ab48ee 100644
--- a/pkgs/tools/admin/salt/default.nix
+++ b/pkgs/tools/admin/salt/default.nix
@@ -27,11 +27,11 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "salt";
-  version = "2019.2.4";
+  version = "2019.2.7";
 
   src = py.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "0ir8gmir4jl21v252vxwgjaskj15wlkhp715jn7h1jb1vfairsxg";
+    sha256 = "0wxqw6rca78bn2afrszbfb62bz2323n7vmnznl9jwgvcgzxvqj6n";
   };
 
   propagatedBuildInputs = with py.pkgs; [
