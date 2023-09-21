From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-to-sqlite: add beautifulsoup4
Date: Thu, 21 Sep 2023 17:43:04 +0000
Message-ID: <256545.patch.cd1501001632@nixpkgs.nixlore.dev>
In-Reply-To: <256545@nixpkgs.nixlore.dev>
References: <256545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256545/commits/cd15010016321b77e1fef44d3af131e34383d9c0
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/github-to-sqlite/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/github-to-sqlite/default.nix b/pkgs/development/python-modules/github-to-sqlite/default.nix
index ed262841773e..341c121696fd 100644
--- a/pkgs/development/python-modules/github-to-sqlite/default.nix
+++ b/pkgs/development/python-modules/github-to-sqlite/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , isPy3k
+, beautifulsoup4
 , pytestCheckHook
 , pyyaml
 , requests
@@ -22,6 +23,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
+    beautifulsoup4
     sqlite-utils
     pyyaml
     requests
