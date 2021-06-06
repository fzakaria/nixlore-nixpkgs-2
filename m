From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flrig: 1.3.54 -> 1.4.0
Date: Sun, 06 Jun 2021 09:38:17 +0000
Message-ID: <125923.patch.b23e400fd0fa@nixpkgs.nixlore.dev>
In-Reply-To: <125923@nixpkgs.nixlore.dev>
References: <125923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125923/commits/b23e400fd0fac4e9ba575e0a3e8e7d8cc0a3c847
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/flrig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/flrig/default.nix b/pkgs/applications/radio/flrig/default.nix
index c927d77bef44..a922ff361508 100644
--- a/pkgs/applications/radio/flrig/default.nix
+++ b/pkgs/applications/radio/flrig/default.nix
@@ -7,12 +7,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "1.3.54";
+  version = "1.4.0";
   pname = "flrig";
 
   src = fetchurl {
     url = "mirror://sourceforge/fldigi/${pname}-${version}.tar.gz";
-    sha256 = "sha256-zw0xi4AVnm8Vi/oWkh13C9BjabOKUtZaVmLN++zKGug=";
+    sha256 = "sha256-CrIDk6cZlB+otO9CWFH7dIO6S3RUuhLLOcb+hkiGCwc=";
   };
 
   buildInputs = [
