From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.pyjwt1: 1.7.1 -> 2.1.0
Date: Mon, 13 Sep 2021 16:42:48 +0000
Message-ID: <137668.patch.99d6a1a4a991@nixpkgs.nixlore.dev>
In-Reply-To: <137668@nixpkgs.nixlore.dev>
References: <137668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137668/commits/99d6a1a4a99141168184f422ce1bfd82b444dff1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyjwt/1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyjwt/1.nix b/pkgs/development/python-modules/pyjwt/1.nix
index 285e5e2e7600..06b596c3a3f6 100644
--- a/pkgs/development/python-modules/pyjwt/1.nix
+++ b/pkgs/development/python-modules/pyjwt/1.nix
@@ -7,11 +7,11 @@
 
 buildPythonPackage rec {
   pname = "PyJWT";
-  version = "1.7.1";
+  version = "2.1.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "15hflax5qkw1v6nssk1r0wkj83jgghskcmn875m3wgvpzdvajncd";
+    sha256 = "fba44e7898bbca160a2b2b501f492824fc8382485d3a6f11ba5d0c1937ce6130";
   };
 
   postPatch = ''
