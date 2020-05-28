From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] airwindows: unstable-2020-05-25 -> unstable-2020-08-24
Date: Thu, 28 May 2020 06:35:46 +0000
Message-ID: <89084.patch.e277c523d147@nixpkgs.nixlore.dev>
In-Reply-To: <89084@nixpkgs.nixlore.dev>
References: <89084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89084/commits/e277c523d147f84c742f6a8b01367711f3310320
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/airwindows/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
index cba58032c892..97f5f06f2b00 100644
--- a/pkgs/applications/audio/airwindows/default.nix
+++ b/pkgs/applications/audio/airwindows/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "airwindows-${version}";
-  version = "2020-05-25";
+  version = "2020-08-24";
 
   src = fetchFromGitHub {
     owner = "airwindows";
     repo = "airwindows";
-    rev = "897c0830e603a950e838a3753f89334bdf56bb71";
-    sha256 = "1mh7c176fdl5y5ixkgzj2j2b7qifp3lgnxmbn6b7bvg3sv5wsxg3";
+    rev = "3022096e8c0e82abdefbc7cae240dd8d0cac5147";
+    sha256 = "1pvnzl486630qhdc6qjgddglgq89lxjh2kgnyl4q2ia9mn36iisx";
   };
 
   vst-sdk = stdenv.mkDerivation rec {
