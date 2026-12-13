From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-aiplatform: 2.10.0 -> 2.12.0
Date: Sun, 13 Dec 2026 04:42:19 +0000
Message-ID: <601673.patch.adca381adfbd@nixpkgs.nixlore.dev>
In-Reply-To: <601673@nixpkgs.nixlore.dev>
References: <601673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601673/commits/adca381adfbdd7fff7850eae12b4377d3fa654b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213044219.vU2beWP_iqo7pR8OIKKjmbetBki3FuF4iMSWuHSB4ZU@z>

---
 .../python-modules/google-cloud-aiplatform/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
index 99f10d62a1d0..7a5e5fe9d069 100644
--- a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
+++ b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
@@ -43,14 +43,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-aiplatform";
-  version = "2.10.0";
+  version = "2.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "python-aiplatform";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MUjrfnHWScRi3bZQhgXT04eqFXaQ4kFoJ4KHHeq6NHY=";
+    hash = "sha256-HCiw70+KGEzT5c9vXCXvmoxSJAENvJNBO8Uu0QgAVrM=";
   };
 
   build-system = [ setuptools ];
