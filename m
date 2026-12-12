From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.victron-mqtt: 2026.12.0 -> 2026.12.7
Date: Sat, 12 Dec 2026 19:08:27 +0000
Message-ID: <601484.patch.bb2d73833995@nixpkgs.nixlore.dev>
In-Reply-To: <601484@nixpkgs.nixlore.dev>
References: <601484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601484/commits/bb2d73833995661f23730d0508c3c1390b5034fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/victron-mqtt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/victron-mqtt/default.nix b/pkgs/development/python-modules/victron-mqtt/default.nix
index 6704a0a9dd6f..5009cbea92a1 100644
--- a/pkgs/development/python-modules/victron-mqtt/default.nix
+++ b/pkgs/development/python-modules/victron-mqtt/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "victron-mqtt";
-  version = "2026.12.0";
+  version = "2026.12.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tomer-w";
     repo = "victron_mqtt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cG/aYbnMPC9+m9aptwdapzoiP9Hnry4k8KcWa2G7Wec=";
+    hash = "sha256-sMMusB0T9F0foUDjy6Wkevhv5+8lYYDl4fSFjkDa9iw=";
   };
 
   build-system = [
