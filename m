From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: 148 -> 150
Date: Sun, 28 Jun 2020 09:22:23 +0000
Message-ID: <91713.patch.8b9e7fd50dc7@nixpkgs.nixlore.dev>
In-Reply-To: <91713@nixpkgs.nixlore.dev>
References: <91713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91713/commits/8b9e7fd50dc70140c24daad8d8c1d45cc5254015
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/diffoscope/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index cf5275fcfe49..784d7494b9b9 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -16,11 +16,11 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "diffoscope";
-  version = "148";
+  version = "150";
 
   src = fetchurl {
     url    = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    sha256 = "1fx3wq5bv12pjcpkd7lvis0vg50apzwvxa5jvcs2dv1r8385wchz";
+    sha256 = "0hsjhcaka4nxbwyyk2gajblsp648km9492aq4100drsgnj5d36hg";
   };
 
   outputs = [ "out" "man" ];
