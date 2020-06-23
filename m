From: "Antoine Roy-Gobeil" <antoine@plot.ly>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.dash-core-components: 1.10.0 -> 1.10.1
Date: Tue, 23 Jun 2020 21:27:14 +0000
Message-ID: <91378.patch.eb34d10d06e2@nixpkgs.nixlore.dev>
In-Reply-To: <91378@nixpkgs.nixlore.dev>
References: <91378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91378/commits/eb34d10d06e2c16aba71474638ba3d50f3a31bc7
X-GitHub-Login: antoinerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dash-core-components/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dash-core-components/default.nix b/pkgs/development/python-modules/dash-core-components/default.nix
index e88591aba9af..a0dec64906ef 100644
--- a/pkgs/development/python-modules/dash-core-components/default.nix
+++ b/pkgs/development/python-modules/dash-core-components/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "dash_core_components";
-  version = "1.10.0";
+  version = "1.10.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1bqvxm7h3b0wah32jrsn919hp4xr1zlkxclbs261mvd57ps0rf9h";
+    sha256 = "02115plwhvyrmal01xp2964w8psysr2kf4ink8mh9z7kmda98l68";
   };
 
   # No tests in archive
