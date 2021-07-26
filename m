From: "Gytis Ivaskevicius" <me@gytis.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix python2Packages.pycairo
Date: Mon, 26 Jul 2021 16:05:47 +0000
Message-ID: <131585.patch.f81c54944d28@nixpkgs.nixlore.dev>
In-Reply-To: <131585@nixpkgs.nixlore.dev>
References: <131585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131585/commits/f81c54944d288e02ed6de649b360ca7435ab0fc2
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python2-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index d100cf26cee2..b6661989673c 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -415,10 +415,10 @@ with self; with super; {
 #
 #  pyblosxom = callPackage ../development/python-modules/pyblosxom { };
 #
-#  pycairo = callPackage ../development/python-modules/pycairo/1.18.nix {
-#    inherit (pkgs) meson;
-#  };
-#
+  pycairo = callPackage ../development/python-modules/pycairo/1.18.nix {
+    inherit (pkgs) meson;
+  };
+
   pycangjie = disabled pycangjie;
 #
 #  pycarddav = callPackage ../development/python-modules/pycarddav { };
