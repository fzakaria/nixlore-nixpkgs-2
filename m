From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] coeurl: 0.2.1 -> 0.3.0
Date: Fri, 13 Jan 2023 02:22:05 +0000
Message-ID: <210471.patch.eb9c77b03d2b@nixpkgs.nixlore.dev>
In-Reply-To: <210471@nixpkgs.nixlore.dev>
References: <210471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210471/commits/eb9c77b03d2b1f6d366938bf15dc391971128659
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/coeurl/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/coeurl/default.nix b/pkgs/development/libraries/coeurl/default.nix
index 40712e8beddd..4d04abee3adc 100644
--- a/pkgs/development/libraries/coeurl/default.nix
+++ b/pkgs/development/libraries/coeurl/default.nix
@@ -11,17 +11,18 @@
 
 stdenv.mkDerivation rec {
   pname = "coeurl";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitLab {
     domain = "nheko.im";
     owner = "nheko-reborn";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-+FIxi019+jnjpo4NhBQ4tb3ObLrEStMN5YD+MrTLa2E=";
+    hash = "sha256-sN+YSddUOdnJLcnHyWdjNm1PpxCwnkwiqSvyrwUrg6w=";
   };
 
   nativeBuildInputs = [ ninja pkg-config meson ];
+
   buildInputs = [ libevent curl spdlog ];
 
   meta = with lib; {
