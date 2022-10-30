From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.sphinxext-opengraph: 0.6.3 -> 0.7.0
Date: Sun, 30 Oct 2022 14:14:26 +0000
Message-ID: <198652.patch.0d0cc1f5c0fd@nixpkgs.nixlore.dev>
In-Reply-To: <198652@nixpkgs.nixlore.dev>
References: <198652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198652/commits/0d0cc1f5c0fd995901469531c65c7b5bc6aeb258
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxext-opengraph/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxext-opengraph/default.nix b/pkgs/development/python-modules/sphinxext-opengraph/default.nix
index 76e5079e9163..3495d86e42d0 100644
--- a/pkgs/development/python-modules/sphinxext-opengraph/default.nix
+++ b/pkgs/development/python-modules/sphinxext-opengraph/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "sphinxext-opengraph";
-  version = "0.6.3";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "wpilibsuite";
     repo = "sphinxext-opengraph";
-    rev = "v${version}";
-    sha256 = "sha256-YR6TlsmND5IhLdbPbmtVhRN2vSZfx70g2a6Yn6y6L/M=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-7d75PocEjtVKCuUxpbRHKyS893g2RIFb7nj0pKs1Vow=";
   };
 
   propagatedBuildInputs = [
