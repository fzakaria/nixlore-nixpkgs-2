From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.flake8-docstrings: update homepage and add changelog
Date: Sat, 25 Feb 2023 12:58:16 +0000
Message-ID: <218241.patch.8f83da493840@nixpkgs.nixlore.dev>
In-Reply-To: <218241@nixpkgs.nixlore.dev>
References: <218241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218241/commits/8f83da4938405cfaed7f943ee4344d43c79b74dd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flake8-docstrings/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flake8-docstrings/default.nix b/pkgs/development/python-modules/flake8-docstrings/default.nix
index a02d900a7f07..e8bfa036408a 100644
--- a/pkgs/development/python-modules/flake8-docstrings/default.nix
+++ b/pkgs/development/python-modules/flake8-docstrings/default.nix
@@ -20,7 +20,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Extension for flake8 which uses pydocstyle to check docstrings";
-    homepage = "https://gitlab.com/pycqa/flake8-docstrings";
+    homepage = "https://github.com/pycqa/flake8-docstrings";
+    changelog = "https://github.com/PyCQA/flake8-docstrings/blob/${version}/HISTORY.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ smaret ];
   };
