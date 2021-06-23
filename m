From: "Colin Nelson" <colin@orthros.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bunnyfetch: unstable-2021-05-24 -> unstable-2021-06-19
Date: Wed, 23 Jun 2021 17:12:19 +0000
Message-ID: <127936.patch.74e4ba987e6b@nixpkgs.nixlore.dev>
In-Reply-To: <127936@nixpkgs.nixlore.dev>
References: <127936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127936/commits/74e4ba987e6b7f6b8d7cc211a9dc1efb7285639b
X-GitHub-Login: orthros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bunnyfetch/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/bunnyfetch/default.nix b/pkgs/tools/misc/bunnyfetch/default.nix
index 37e1be80e3c3..37a65d8c0718 100644
--- a/pkgs/tools/misc/bunnyfetch/default.nix
+++ b/pkgs/tools/misc/bunnyfetch/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "bunnyfetch";
-  version = "unstable-2021-05-24";
+  version = "unstable-2021-06-19";
 
   src = fetchFromGitHub {
-    owner = "Mewyuna";
-    repo = pname;
-    rev = "7bcc45fb590b37f410e60af893e679eb0729ecb1";
-    sha256 = "1lgqrwmxdxd1d99rr0akydfwcsbcmz75fkbq9zrl842rksnp5q3r";
+    owner = "Rosettea";
+    repo = "bunnyfetch";
+    rev = "24370338b936bae1ebdefea73e8372ac0b4d2858";
+    sha256 = "09wcffx6ak4djm2lrxq43n27p9qmczng4rf11qpwx3w4w67jvpz9";
   };
 
   vendorSha256 = "1vv69y0x06kn99lw995sbkb7vgd0yb18flkr2ml8ss7q2yvz37vi";
@@ -16,11 +16,9 @@ buildGoModule rec {
   # No upstream tests
   doCheck = false;
 
-  subPackages = [ "." ];
-
   meta = with lib; {
     description = "Tiny system info fetch utility";
-    homepage = "https://github.com/Mewyuna/bunnyfetch";
+    homepage = "https://github.com/Rosettea/bunnyfetch";
     license = licenses.mit;
     maintainers = with maintainers; [ devins2518 ];
     platforms = platforms.linux;
