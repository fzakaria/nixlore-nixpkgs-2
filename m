From: "Kira" <llathasa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetch-scm: 0.1.5 -> 0.1.6
Date: Fri, 24 Mar 2023 06:58:56 +0000
Message-ID: <222850.patch.396157ef673b@nixpkgs.nixlore.dev>
In-Reply-To: <222850@nixpkgs.nixlore.dev>
References: <222850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222850/commits/396157ef673b6e0aee669853418d4d343cda8639
X-GitHub-Login: q60
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fetch-scm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/fetch-scm/default.nix b/pkgs/tools/misc/fetch-scm/default.nix
index cd8026c19298..3e8a3e63e80a 100644
--- a/pkgs/tools/misc/fetch-scm/default.nix
+++ b/pkgs/tools/misc/fetch-scm/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fetch-scm";
-  version = "0.1.5";
+  version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "KikyTokamuro";
     repo = "fetch.scm";
     rev = "v${version}";
-    sha256 = "sha256-H89VCNAYnTwVEqyInATvLHIB7ioe2zvIGTAM2MUo7+g=";
+    sha256 = "sha256-WdYi8EVxQ6xPtld8JyZlUmgpxroevBehtkRANovMh2E=";
   };
 
   dontBuild = true;
