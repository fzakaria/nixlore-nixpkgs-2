From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/aspy-refactor-imports/default.nix
Date: Thu, 24 Mar 2022 17:05:21 +0000
Message-ID: <165653.patch.d3face8ec4e6@nixpkgs.nixlore.dev>
In-Reply-To: <165653@nixpkgs.nixlore.dev>
References: <165653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165653/commits/d3face8ec4e6a0c2fd6abaed1172728e50a8466a
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aspy-refactor-imports/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aspy-refactor-imports/default.nix b/pkgs/development/python-modules/aspy-refactor-imports/default.nix
index 8fceec83d5d5..9ec0cf55d42d 100644
--- a/pkgs/development/python-modules/aspy-refactor-imports/default.nix
+++ b/pkgs/development/python-modules/aspy-refactor-imports/default.nix
@@ -8,8 +8,8 @@
 buildPythonPackage rec {
   pname = "aspy-refactor-imports";
   version = "3.0.1";
-
   disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "asottile";
     repo = "aspy.refactor_imports";
