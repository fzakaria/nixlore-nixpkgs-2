From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openccu-loom-client: 2026.11.15 -> 2026.12.4
Date: Sun, 13 Dec 2026 06:50:44 +0000
Message-ID: <601717.patch.45556542dc10@nixpkgs.nixlore.dev>
In-Reply-To: <601717@nixpkgs.nixlore.dev>
References: <601717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601717/commits/45556542dc10f1453e11f0e594dce3c13728547e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openccu-loom-client/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-loom-client/default.nix b/pkgs/development/python-modules/openccu-loom-client/default.nix
index 7cf203821e0c..93d0efa98d1a 100644
--- a/pkgs/development/python-modules/openccu-loom-client/default.nix
+++ b/pkgs/development/python-modules/openccu-loom-client/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-loom-client";
-  version = "2026.11.15";
+  version = "2026.12.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "openccu-loom-client";
     tag = finalAttrs.version;
-    hash = "sha256-+h5qZRFE0TbT0fzrl/D3G+thHmsxwkx0EtLqltiLan4=";
+    hash = "sha256-1WB7wvK437js1KE5k51iDRN/G9USGaHXEifFv6kbsRo=";
   };
 
   build-system = [ setuptools ];
