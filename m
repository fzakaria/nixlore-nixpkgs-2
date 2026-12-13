From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oic: 1.8.0 -> 1.8.1
Date: Sun, 13 Dec 2026 21:50:39 +0000
Message-ID: <602062.patch.98368ca19725@nixpkgs.nixlore.dev>
In-Reply-To: <602062@nixpkgs.nixlore.dev>
References: <602062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602062/commits/98368ca1972531097f77e1228897f566e7af9d15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oic/default.nix b/pkgs/development/python-modules/oic/default.nix
index 90b13026cd39..4e969b037e7c 100644
--- a/pkgs/development/python-modules/oic/default.nix
+++ b/pkgs/development/python-modules/oic/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "oic";
-  version = "1.8.0";
+  version = "1.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CZ-NIC";
     repo = "pyoidc";
     tag = version;
-    hash = "sha256-QEEuCjtUgkjJSaR+s8mNzP75QeWwQV8sb/eMqm/FBXE=";
+    hash = "sha256-H+/g3bys1bpdVkKAhCpC1us/IuxHQm9V3BqPRPF3hRU=";
   };
 
   build-system = [
