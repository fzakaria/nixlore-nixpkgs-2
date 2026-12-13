From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiddit: 3.9.7 -> 3.10.0
Date: Sun, 13 Dec 2026 23:43:20 +0000
Message-ID: <602122.patch.f1c0eab59902@nixpkgs.nixlore.dev>
In-Reply-To: <602122@nixpkgs.nixlore.dev>
References: <602122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602122/commits/f1c0eab59902ba185e1f9591096445e088e9d47b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiddit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tiddit/package.nix b/pkgs/by-name/ti/tiddit/package.nix
index 4ea18e935141..33abd6989cea 100644
--- a/pkgs/by-name/ti/tiddit/package.nix
+++ b/pkgs/by-name/ti/tiddit/package.nix
@@ -8,14 +8,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tiddit";
-  version = "3.9.7";
+  version = "3.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SciLifeLab";
     repo = "TIDDIT";
     tag = "TIDDIT-${finalAttrs.version}";
-    hash = "sha256-B3vUxLEnOdX733iGOfMmueVaSEqMmlp6fN4M8oElNNQ=";
+    hash = "sha256-kEQVuZ3pjuVthO0+tDqJFPRi/qVVZLHcoZRUkOvLyzw=";
   };
 
   build-system = with python3Packages; [
