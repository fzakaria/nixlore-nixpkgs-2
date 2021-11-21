From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] icingaweb2-ipl: 0.6.1 -> 0.7.0
Date: Sun, 21 Nov 2021 14:43:47 +0000
Message-ID: <146872.patch.996f991b5dee@nixpkgs.nixlore.dev>
In-Reply-To: <146872@nixpkgs.nixlore.dev>
References: <146872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146872/commits/996f991b5deed60fc613e2d62b414c96335127d8
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/icingaweb2/ipl.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/icingaweb2/ipl.nix b/pkgs/servers/icingaweb2/ipl.nix
index 20b29962b7c6..7e67e645be91 100644
--- a/pkgs/servers/icingaweb2/ipl.nix
+++ b/pkgs/servers/icingaweb2/ipl.nix
@@ -2,13 +2,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "icingaweb2-ipl";
-  version = "0.6.1";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "Icinga";
     repo = "icinga-php-library";
     rev = "v${version}";
-    sha256 = "sha256-5xlvwB1o6d3mWd0TSybQW9s88q6A7KrledY1L8xaxLU=";
+    sha256 = "sha256:118bg9mxjxajm2ydbycgqdmdx8przwxblsaxc373r0g1dp1lv0fz";
   };
 
   installPhase = ''
