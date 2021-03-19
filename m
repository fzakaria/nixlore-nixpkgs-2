From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pydash: different homepage
Date: Fri, 19 Mar 2021 20:56:08 +0000
Message-ID: <116969.patch.d0a55e85bbb2@nixpkgs.nixlore.dev>
In-Reply-To: <116969@nixpkgs.nixlore.dev>
References: <116969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116969/commits/d0a55e85bbb2777069638fd51f7d21a0f3ae9c33
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/pydash/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydash/default.nix b/pkgs/development/python-modules/pydash/default.nix
index da12bf363908..7d75896397f3 100644
--- a/pkgs/development/python-modules/pydash/default.nix
+++ b/pkgs/development/python-modules/pydash/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   checkInputs = [ mock pytestCheckHook invoke ];
 
   meta = with lib; {
-    homepage = "https://pypi.org/project/pydash/";
+    homepage = "https://github.com/dgilland/pydash";
     description = "The kitchen sink of Python utility libraries for doing \"stuff\" in a functional way. Based on the Lo-Dash Javascript library.";
     license = licenses.mit;
     maintainers = with maintainers; [ ma27 ];
