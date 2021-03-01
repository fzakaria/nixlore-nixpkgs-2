From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libebml: 1.4.1 -> 1.4.2
Date: Mon, 01 Mar 2021 11:56:58 +0000
Message-ID: <114742.patch.f0137d68126d@nixpkgs.nixlore.dev>
In-Reply-To: <114742@nixpkgs.nixlore.dev>
References: <114742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114742/commits/f0137d68126d79d2af7c5604c0637ec7fe26eb89
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libebml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libebml/default.nix b/pkgs/development/libraries/libebml/default.nix
index e7a877962ccd..1c8e8f27cf6e 100644
--- a/pkgs/development/libraries/libebml/default.nix
+++ b/pkgs/development/libraries/libebml/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libebml";
-  version = "1.4.1";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
     owner  = "Matroska-Org";
     repo   = "libebml";
     rev    = "release-${version}";
-    sha256 = "04bn1i7g4vwmkv3hv26rmcb59zkl2rh37qnfjm52j560bjlyd7im";
+    sha256 = "sha256-Rejp6d7ODF6twGhL+D80kTb9oMTUKd0dNQJltZSlMcI=";
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
