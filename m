From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riemann_c_client: 1.10.5 -> 2.0.0
Date: Sun, 03 Apr 2022 17:10:22 +0000
Message-ID: <167053.patch.a37955cd4f60@nixpkgs.nixlore.dev>
In-Reply-To: <167053@nixpkgs.nixlore.dev>
References: <167053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167053/commits/a37955cd4f60e8e358cabf7400e9f4a7c9908b71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/riemann-c-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/riemann-c-client/default.nix b/pkgs/tools/misc/riemann-c-client/default.nix
index 1a81372d7f60..253a21f811f2 100644
--- a/pkgs/tools/misc/riemann-c-client/default.nix
+++ b/pkgs/tools/misc/riemann-c-client/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "riemann-c-client";
-  version = "1.10.5";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "algernon";
     repo = "riemann-c-client";
     rev = "riemann-c-client-${version}";
-    sha256 = "sha256-LuI9XFDPx0qw/+kkpXd0FOMESERAp31R1+ttkGuJnPA=";
+    sha256 = "sha256-nEMHFAGRU97z2th9OgZ6fhU8okzYMl5FyckV6Ut2+3w=";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config ];
