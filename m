From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] log4shell-detector: unstable-2021-12-14 -> unstable-2021-12-15
Date: Wed, 15 Dec 2021 11:00:19 +0000
Message-ID: <150829.patch.8fbc313d9a1d@nixpkgs.nixlore.dev>
In-Reply-To: <150829@nixpkgs.nixlore.dev>
References: <150829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150829/commits/8fbc313d9a1d88146de7b6ed5de04e7eb4e0ab9a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/log4shell-detector/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/log4shell-detector/default.nix b/pkgs/tools/security/log4shell-detector/default.nix
index 27a0eb41ad5c..bf46793fe824 100644
--- a/pkgs/tools/security/log4shell-detector/default.nix
+++ b/pkgs/tools/security/log4shell-detector/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "log4shell-detector";
-  version = "unstable-2021-12-14";
+  version = "unstable-2021-12-15";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "Neo23x0";
     repo = pname;
-    rev = "7bc368f376b8d95282193eac6ea3970c363577d5";
-    sha256 = "sha256-MLKd2moMLwAZXqZ5I/pIYzV0PqVwSpze3gNM0IioI1E=";
+    rev = "66d974af40049c0cab7b0d7f988e5d705031f3af";
+    sha256 = "sha256-wKNJWbnDPY3+k7RwEjJws1h4nIqL22Dr2m88CbJZ/rg=";
   };
 
   checkInputs = with python3.pkgs; [
