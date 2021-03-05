From: =?utf-8?q?Vojt=C4=9Bch_K=C3=A1n=C4=9B?= <vojtech.kane@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] mirage: 0.6.4 -> 0.7.0
Date: Fri, 05 Mar 2021 13:59:11 +0000
Message-ID: <115189.patch.47824c12c749@nixpkgs.nixlore.dev>
In-Reply-To: <115189@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189/commits/47824c12c749091ab1b45999e2f9599d26441a2e
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/mirage/default.nix     | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/mirage/default.nix b/pkgs/applications/networking/instant-messengers/mirage/default.nix
index 3b6b9bfc6f91..5e5792005117 100644
--- a/pkgs/applications/networking/instant-messengers/mirage/default.nix
+++ b/pkgs/applications/networking/instant-messengers/mirage/default.nix
@@ -7,19 +7,20 @@
 let
   pypkgs = with python3Packages; [
     aiofiles filetype matrix-nio appdirs cairosvg
-    pymediainfo setuptools html-sanitizer mistune blist
-    pyotherside
+    pymediainfo setuptools html-sanitizer mistune
+    pyotherside plyer sortedcontainers watchgod
+    redbaron hsluv simpleaudio dbus-python
   ];
 in
 mkDerivation rec {
   pname = "mirage";
-  version = "0.6.4";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "mirukana";
     repo = pname;
     rev = "v${version}";
-    sha256 = "15x0x2rf4fzsd0zr84fq3j3ddzkgc5il8s54jpxk8wl4ah03g4nv";
+    sha256 = "sha256-MAXjZoW4qfV4OI964gGQs5ZBJIn9gmvQCi6FnEKeKWM=";
     fetchSubmodules = true;
   };
 
