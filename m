From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.sip_4: 4.19.24 -> 4.19.25
Date: Mon, 03 May 2021 11:49:57 +0000
Message-ID: <121588.patch.e951b632f680@nixpkgs.nixlore.dev>
In-Reply-To: <121588@nixpkgs.nixlore.dev>
References: <121588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121588/commits/e951b632f680563b9c3e3b4ca6c6202be0dca56e
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sip/4.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sip/4.x.nix b/pkgs/development/python-modules/sip/4.x.nix
index 0027c1c0ba5f..5334d1196344 100644
--- a/pkgs/development/python-modules/sip/4.x.nix
+++ b/pkgs/development/python-modules/sip/4.x.nix
@@ -2,14 +2,14 @@
 
 buildPythonPackage rec {
   pname = sip-module;
-  version = "4.19.24";
+  version = "4.19.25";
   format = "other";
 
   disabled = isPyPy;
 
   src = fetchurl {
     url = "https://www.riverbankcomputing.com/static/Downloads/sip/${version}/sip-${version}.tar.gz";
-    sha256 = "1ra15vb5i9gkg2vdvh16cq9x2mmzw1yi3xphxs8q34q1pf83gkgd";
+    sha256 = "04a23cgsnx150xq86w1z44b6vr2zyazysy9mqax0fy346zlr77dk";
   };
 
   configurePhase = ''
