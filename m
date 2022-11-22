From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hatch: 1.6.3 -> 1.11.1
Date: Tue, 22 Nov 2022 04:40:20 +0000
Message-ID: <202301.patch.edc426e4b904@nixpkgs.nixlore.dev>
In-Reply-To: <202301@nixpkgs.nixlore.dev>
References: <202301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202301/commits/edc426e4b904a0042f29e98bef3f73a8275165d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/hatch/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/hatch/default.nix b/pkgs/development/tools/hatch/default.nix
index 952a8ecb16cb..f8a730dd7af7 100644
--- a/pkgs/development/tools/hatch/default.nix
+++ b/pkgs/development/tools/hatch/default.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "hatch";
-  version = "1.6.3";
+  version = "1.11.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "hatch";
-    rev = "hatch-v${version}";
-    hash = "sha256-3nPh6F+TmLoogz9FgaZMub7hPJIzANCY4oWk9Mq22Pc=";
+    rev = "refs/tags/hatchling-v${version}";
+    hash = "sha256-xTJFRbzHdwtzqfMCV0NDf+8Gr3ScHcajvxFvRmFl734=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
