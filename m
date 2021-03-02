From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grc: 1.11.3 -> 1.12
Date: Tue, 02 Mar 2021 23:08:38 +0000
Message-ID: <114908.patch.bc3b0d44e9bd@nixpkgs.nixlore.dev>
In-Reply-To: <114908@nixpkgs.nixlore.dev>
References: <114908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114908/commits/bc3b0d44e9bd8ad9cf082054efee9c42b5637992
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/grc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/grc/default.nix b/pkgs/tools/misc/grc/default.nix
index 8fe35012090d..d55ea9ec91ab 100644
--- a/pkgs/tools/misc/grc/default.nix
+++ b/pkgs/tools/misc/grc/default.nix
@@ -2,14 +2,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "grc";
-  version = "1.11.3";
+  version = "1.12";
   format = "other";
 
   src = fetchFromGitHub {
     owner  = "garabik";
     repo   = "grc";
     rev    = "v${version}";
-    sha256 = "0b3wx9zr7l642hizk93ysbdss7rfymn22b2ykj4kpkf1agjkbv35";
+    sha256 = "1020dfnb0fh7x9xfqgsxfjjryhwgfnq33bjfvn5lidq3mf7zb62w";
   };
 
   postPatch = ''
