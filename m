From: "ralismark" <13449732+ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csvkit: add setuptools to propagatedBuildInputs
Date: Tue, 02 May 2023 05:36:06 +0000
Message-ID: <229410.patch.e7ef329b7bf9@nixpkgs.nixlore.dev>
In-Reply-To: <229410@nixpkgs.nixlore.dev>
References: <229410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229410/commits/e7ef329b7bf9d4f8b7302a031a21572ffacd5b1d
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/csvkit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/csvkit/default.nix b/pkgs/tools/text/csvkit/default.nix
index 96383fa87f9e..31f680966c1b 100644
--- a/pkgs/tools/text/csvkit/default.nix
+++ b/pkgs/tools/text/csvkit/default.nix
@@ -38,6 +38,7 @@ python.pkgs.buildPythonApplication rec {
     agate-excel
     agate-dbf
     agate-sql
+    setuptools # csvsql imports pkg_resources
   ];
 
   nativeCheckInputs = with python.pkgs; [
