From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salt: 3003.3 -> 3003.4
Date: Mon, 28 Mar 2022 20:22:39 +0000
Message-ID: <166136.patch.12dbe338331c@nixpkgs.nixlore.dev>
In-Reply-To: <166136@nixpkgs.nixlore.dev>
References: <166136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166136/commits/12dbe338331c44b3abb52096cd2e4c547f11c1fa
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix some CVEs: https://saltproject.io/security_announcements/salt-security-advisory-release/
---
 pkgs/tools/admin/salt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
index 9e411e1ae3a4..d593855fe018 100644
--- a/pkgs/tools/admin/salt/default.nix
+++ b/pkgs/tools/admin/salt/default.nix
@@ -7,11 +7,11 @@
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "salt";
-  version = "3003.3";
+  version = "3003.4";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "pvnIyLXiYA6oYgtKZzcd4XYRvrT42X5LubCzCKN+0eI=";
+    sha256 = "53uAjlG0HX5Jae4VWIrAT9DbmzPfonEPVEGNfrOHJM0=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
