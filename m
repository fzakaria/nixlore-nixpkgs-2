From: "Ram Kromberg" <ramkromberg@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] footswitch: 20201-03-17 -> 2022-04-12
Date: Sat, 28 May 2022 02:00:13 +0000
Message-ID: <175055.patch.3dd348cca9f6@nixpkgs.nixlore.dev>
In-Reply-To: <175055@nixpkgs.nixlore.dev>
References: <175055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175055/commits/3dd348cca9f60717cee2568b1cd83b11901e9777
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/footswitch/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/inputmethods/footswitch/default.nix b/pkgs/tools/inputmethods/footswitch/default.nix
index 9cfdbd393bd9..a01069c9284f 100644
--- a/pkgs/tools/inputmethods/footswitch/default.nix
+++ b/pkgs/tools/inputmethods/footswitch/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation {
   pname = "footswitch";
-  version = "unstable-20201-03-17";
+  version = "unstable-2022-04-12";
 
   src = fetchFromGitHub {
     owner = "rgerganov";
     repo = "footswitch";
-    rev = "aa0b10f00d3e76dac27b55b88c8d44c0c406f7f0";
-    sha256 = "sha256-SikYiBN7jbH5I1x5wPCF+buwFp1dt35cVxAN6lWkTN0=";
+    rev = "1cf63643e18e688e4ebe96451db24edf52338cc0";
+    sha256 = "0gfvi2wgrljndyz889cjjh2q13994fnaf11n7hpdd82c4wgg06kj";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
     substituteInPlace Makefile \
       --replace /usr/local $out \
       --replace /usr/bin/install install \
-      --replace /etc/udev/rules.d $out/lib/udev/rules.d
+      --replace /etc/udev $out/lib/udev
   '';
 
   preInstall = ''
