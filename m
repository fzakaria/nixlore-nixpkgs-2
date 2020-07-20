From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stretchly: 0.21.1 -> 1.0.0
Date: Mon, 20 Jul 2020 13:11:30 +0000
Message-ID: <93530.patch.066f902996fb@nixpkgs.nixlore.dev>
In-Reply-To: <93530@nixpkgs.nixlore.dev>
References: <93530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93530/commits/066f902996fb30a918724463ee868290b1f8e170
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/stretchly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/stretchly/default.nix b/pkgs/applications/misc/stretchly/default.nix
index 87e8316c2c4f..bd9698d71640 100644
--- a/pkgs/applications/misc/stretchly/default.nix
+++ b/pkgs/applications/misc/stretchly/default.nix
@@ -5,11 +5,11 @@
 
 stdenv.mkDerivation rec {
   pname = "stretchly";
-  version = "0.21.1";
+  version = "1.0.0";
 
   src = fetchurl {
     url = "https://github.com/hovancik/stretchly/releases/download/v${version}/stretchly-${version}.tar.xz";
-    sha256 = "0776pywyqylwd33m85l4wdr89x0q9xkrjgliag10fp1bswz844lf";
+    sha256 = "13ik67rvm58vxjzda4w25s7rwrhz1870w9lc0p18ky6hic94v5rq";
   };
 
   nativeBuildInputs = [
