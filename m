From: "Romanos Skiadas" <rom.skiad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-iris: 3.58.0 -> 3.58.2
Date: Wed, 08 Sep 2021 12:22:34 +0000
Message-ID: <137099.patch.5f88ab504431@nixpkgs.nixlore.dev>
In-Reply-To: <137099@nixpkgs.nixlore.dev>
References: <137099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137099/commits/5f88ab504431ba042cfd03f8a80a9e6497c6fb06
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/iris.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/iris.nix b/pkgs/applications/audio/mopidy/iris.nix
index 131b2c680b9b..c4e231ad4099 100644
--- a/pkgs/applications/audio/mopidy/iris.nix
+++ b/pkgs/applications/audio/mopidy/iris.nix
@@ -2,11 +2,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "Mopidy-Iris";
-  version = "3.58.0";
+  version = "3.58.2";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "1bsmc4p7b6v4mm8fi9zsy0knzdccnz1dc6ckrdr18kw2ji0hiyx2";
+    sha256 = "1cni9dd1c97bp92crjhsbwml12z8i6wkmj79zz8qvk46k8ixy3vp";
   };
 
   propagatedBuildInputs = [
