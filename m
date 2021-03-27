From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.croniter: 1.0.9 -> 1.0.10
Date: Sat, 27 Mar 2021 01:02:14 +0000
Message-ID: <117742.patch.40eafca64ba2@nixpkgs.nixlore.dev>
In-Reply-To: <117742@nixpkgs.nixlore.dev>
References: <117742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117742/commits/40eafca64ba22e69f4377fcc1bcdce41d9015402
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/croniter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/croniter/default.nix b/pkgs/development/python-modules/croniter/default.nix
index 577fef8d79d9..bd70112b390f 100644
--- a/pkgs/development/python-modules/croniter/default.nix
+++ b/pkgs/development/python-modules/croniter/default.nix
@@ -10,11 +10,11 @@
 
 buildPythonPackage rec {
   pname = "croniter";
-  version = "1.0.9";
+  version = "1.0.10";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "708532f70584207e23ef2989ca40f367e6238bfe050133a1aff43e1e0e6f6092";
+    sha256 = "364c48e393060295c3161588a6556d5c890b5c34299973c393adbe4488ca1ecb";
   };
 
   propagatedBuildInputs = [
