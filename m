From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.jupyter_server: 1.19.1 -> 1.23.3
Date: Tue, 11 Oct 2022 12:23:56 +0000
Message-ID: <195519.patch.fc49e8993412@nixpkgs.nixlore.dev>
In-Reply-To: <195519@nixpkgs.nixlore.dev>
References: <195519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195519/commits/fc49e899341201dec644d6be98c3bb6662279e6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyter_server/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter_server/default.nix b/pkgs/development/python-modules/jupyter_server/default.nix
index 791e238f3874..712f77e0933a 100644
--- a/pkgs/development/python-modules/jupyter_server/default.nix
+++ b/pkgs/development/python-modules/jupyter_server/default.nix
@@ -30,12 +30,12 @@
 
 buildPythonPackage rec {
   pname = "jupyter_server";
-  version = "1.19.1";
+  version = "1.23.3";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-0cw1lpRYSXQrw+7fBpn+61CtbGBF6+8CqSmLfxPCfp8=";
+    sha256 = "sha256-9/ei+dNvQVCtElr+8OILHHbI/4PrXjn7AtO53w+beas=";
   };
 
   propagatedBuildInputs = [
