From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.cloudflare: 2.8.15 -> 2.9.7
Date: Thu, 31 Mar 2022 02:04:30 +0000
Message-ID: <166514.patch.5f5d8206bec0@nixpkgs.nixlore.dev>
In-Reply-To: <166514@nixpkgs.nixlore.dev>
References: <166514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166514/commits/5f5d8206bec0211e63c7be5f502812dc8a545074
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cloudflare/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cloudflare/default.nix b/pkgs/development/python-modules/cloudflare/default.nix
index 39e3fe9d84cb..6480a823b769 100644
--- a/pkgs/development/python-modules/cloudflare/default.nix
+++ b/pkgs/development/python-modules/cloudflare/default.nix
@@ -11,11 +11,11 @@
 
 buildPythonPackage rec {
   pname = "cloudflare";
-  version = "2.8.15";
+  version = "2.9.7";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1f47bd324f80e91487dea2c79be934b1dc612bcfa63e784dcf74c6a2f52a41cc";
+    sha256 = "sha256-S82MJyulhM6L8cO4akwv+3tdY5qhkNHZr3gROMmSFmU=";
   };
 
   propagatedBuildInputs = [
