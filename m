From: "skorpy" <skorpy@frankfurt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remmina: 1.4.30 -> 1.4.31
Date: Mon, 19 Jun 2023 15:45:43 +0000
Message-ID: <238610.patch.9005e6565b12@nixpkgs.nixlore.dev>
In-Reply-To: <238610@nixpkgs.nixlore.dev>
References: <238610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238610/commits/9005e6565b12f2de1caebce1a9f8b7727510a38e
X-GitHub-Login: skorpy2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/remmina/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
index a76bad22c9e2..345e838c8cd6 100644
--- a/pkgs/applications/networking/remote/remmina/default.nix
+++ b/pkgs/applications/networking/remote/remmina/default.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "remmina";
-  version = "1.4.30";
+  version = "1.4.31";
 
   src = fetchFromGitLab {
     owner  = "Remmina";
     repo   = "Remmina";
     rev    = "v${version}";
-    sha256 = "sha256-VYBolB6VJ3lT/rNl87qMW5DU5rdFCNvKezSLzx5y1JI=";
+    sha256 = "sha256-oEgpav4oQ9Sld9PY4TsutS5xEnhQgOHnpQhDesRFTeQ=";
   };
 
   nativeBuildInputs = [ cmake ninja pkg-config wrapGAppsHook ];
