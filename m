From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.hahomematic: 2022.12.4 -> 2022.12.5
Date: Mon, 19 Dec 2022 21:15:24 +0000
Message-ID: <206919.patch.7609d9d94b3b@nixpkgs.nixlore.dev>
In-Reply-To: <206919@nixpkgs.nixlore.dev>
References: <206919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206919/commits/7609d9d94b3b548b2856c7f680587d69f6ef9370
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danielperna84/hahomematic/compare/refs/tags/2022.12.4...2022.12.5

Changelog: https://github.com/danielperna84/hahomematic/releases/tag/2022.12.5
---
 pkgs/development/python-modules/hahomematic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hahomematic/default.nix b/pkgs/development/python-modules/hahomematic/default.nix
index 0ca4e6acc4b6..b6f8c97a963d 100644
--- a/pkgs/development/python-modules/hahomematic/default.nix
+++ b/pkgs/development/python-modules/hahomematic/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "hahomematic";
-  version = "2022.12.4";
+  version = "2022.12.5";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "danielperna84";
     repo = pname;
     rev = "refs/tags/${version}";
-    sha256 = "sha256-/JX9YlH642MbCs2ChMKFiD0+e5eWUTeY5o9EsUGgbl8=";
+    sha256 = "sha256-DlFudYIoh3luc2v4fgucpV+jTs4Bn8uSs+1YATxA6U0=";
   };
 
   nativeBuildInputs = [
