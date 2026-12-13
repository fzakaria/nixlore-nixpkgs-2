From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psd-tools: 1.27.0 -> 1.28.0
Date: Sun, 13 Dec 2026 13:31:19 +0000
Message-ID: <601855.patch.9934e9051699@nixpkgs.nixlore.dev>
In-Reply-To: <601855@nixpkgs.nixlore.dev>
References: <601855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601855/commits/9934e9051699155945736fcc4054e06766c30d84
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 858397ef8d51da87b1acd07215b5a1214413cdf2)
---
 pkgs/development/python-modules/psd-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psd-tools/default.nix b/pkgs/development/python-modules/psd-tools/default.nix
index 0c69ea2456ec..6dc2333549cd 100644
--- a/pkgs/development/python-modules/psd-tools/default.nix
+++ b/pkgs/development/python-modules/psd-tools/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "psd-tools";
-  version = "1.27.0";
+  version = "1.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "psd-tools";
     repo = "psd-tools";
     tag = "v${version}";
-    hash = "sha256-NHkJukQYGzfXp1FMvCPEMW7pxVPWiyt3jgjTBE2WDQA=";
+    hash = "sha256-yWbUhhxDukNPOdrtBghHpf3M8IyaRvq1LGU88TcWSy4=";
   };
 
   build-system = [
