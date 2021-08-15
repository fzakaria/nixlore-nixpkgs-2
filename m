From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.google-cloud-vision: 2.3.2 -> 2.4.2
Date: Sun, 15 Aug 2021 11:19:11 +0000
Message-ID: <134167.patch.5c3e86409b49@nixpkgs.nixlore.dev>
In-Reply-To: <134167@nixpkgs.nixlore.dev>
References: <134167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134167/commits/5c3e86409b492e13fb1fa4264a4ff13c5d3eb174
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-vision/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-vision/default.nix b/pkgs/development/python-modules/google-cloud-vision/default.nix
index 96360d8dc4e4..9aeeb64f0710 100644
--- a/pkgs/development/python-modules/google-cloud-vision/default.nix
+++ b/pkgs/development/python-modules/google-cloud-vision/default.nix
@@ -11,11 +11,11 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-vision";
-  version = "2.3.2";
+  version = "2.4.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "65ed06725377670fc1b21d474237922f29674d0f99a472b0c84683aa02af70a4";
+    sha256 = "059881487da7676b671e2e8ad7e222e62fd9ac6272c87d7eea1bab9aa55f61c3";
   };
 
   propagatedBuildInputs = [ libcst google-api-core proto-plus];
