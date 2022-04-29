From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.pynrrd: 0.4.2 -> 0.4.3
Date: Fri, 29 Apr 2022 04:20:33 +0000
Message-ID: <170844.patch.db25cc63f17b@nixpkgs.nixlore.dev>
In-Reply-To: <170844@nixpkgs.nixlore.dev>
References: <170844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170844/commits/db25cc63f17b7e6287bc30344274fdda03e058a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynrrd/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pynrrd/default.nix b/pkgs/development/python-modules/pynrrd/default.nix
index 641cd6bd1280..612e5075807b 100644
--- a/pkgs/development/python-modules/pynrrd/default.nix
+++ b/pkgs/development/python-modules/pynrrd/default.nix
@@ -6,13 +6,13 @@
 
 buildPythonPackage rec {
   pname = "pynrrd";
-  version = "0.4.2";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "mhe";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "1wn3ara3i19fi1y9a5j4imyczpa6dkkzd5djggxg4kkl1ff9awrj";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-4UM2NAKWfsjxAoLQCFSPVKG5GukxqppywqvLM0V/dIs=";
   };
 
   propagatedBuildInputs = [ numpy ];
