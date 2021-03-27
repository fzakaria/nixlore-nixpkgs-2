From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.dockerspawner: 0.11.1 -> 12.0.0
Date: Sat, 27 Mar 2021 03:57:05 +0000
Message-ID: <117750.patch.afb95b995b30@nixpkgs.nixlore.dev>
In-Reply-To: <117750@nixpkgs.nixlore.dev>
References: <117750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117750/commits/afb95b995b309791d21a30b72ffe3b1ee1d39cfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dockerspawner/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dockerspawner/default.nix b/pkgs/development/python-modules/dockerspawner/default.nix
index 192fb94bd45a..d6a08da88067 100644
--- a/pkgs/development/python-modules/dockerspawner/default.nix
+++ b/pkgs/development/python-modules/dockerspawner/default.nix
@@ -8,11 +8,11 @@
 
 buildPythonPackage rec {
   pname = "dockerspawner";
-  version = "0.11.1";
+  version = "12.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "83fd8ee012bb32432cb57bd408ff65534749aed8696648e6ac029a87fc474928";
+    sha256 = "b2cf2f4284b71f0bf34bc79c622f54805275167c83b446dfc05d8ee27294d60b";
   };
 
   propagatedBuildInputs = [
