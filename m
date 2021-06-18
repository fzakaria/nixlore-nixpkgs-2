From: "Eamonn Coughlan" <eamonn+nix@rxd4.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplin-desktop: 1.8.5 -> 2.0.11
Date: Fri, 18 Jun 2021 20:40:10 +0000
Message-ID: <127408.patch.3d8979c4cbd2@nixpkgs.nixlore.dev>
In-Reply-To: <127408@nixpkgs.nixlore.dev>
References: <127408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127408/commits/3d8979c4cbd2f2f90a2132b9e483a870a37b3828
X-GitHub-Login: ecoughlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/joplin-desktop/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/joplin-desktop/default.nix b/pkgs/applications/misc/joplin-desktop/default.nix
index 2d9a2ca59045..e308eadaeecd 100644
--- a/pkgs/applications/misc/joplin-desktop/default.nix
+++ b/pkgs/applications/misc/joplin-desktop/default.nix
@@ -2,7 +2,7 @@
 
 let
   pname = "joplin-desktop";
-  version = "1.8.5";
+  version = "2.0.11";
   name = "${pname}-${version}";
 
   inherit (stdenv.hostPlatform) system;
@@ -16,8 +16,8 @@ let
   src = fetchurl {
     url = "https://github.com/laurent22/joplin/releases/download/v${version}/Joplin-${version}.${suffix}";
     sha256 = {
-      x86_64-linux = "11csbr72i5kac2bk7wpa877lay2z1n58s0yildkfnjy552ihdxny";
-      x86_64-darwin = "1n0ni3ixml99ag83bcn5wg6f0kldjhwkkddd9km37ykr8vxxl952";
+      x86_64-linux = "0c4174x5mabhndzc80lgcv4jadqwjafgc69vraagqd7vrsgw04ka";
+      x86_64-darwin = "16777186qd123lrl2yiy13zc80xnhg36qwpw65hpk4zf8yhm8qvc";
     }.${system} or throwSystem;
   };
 
