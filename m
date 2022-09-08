From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gam: 6.22 -> 6.25
Date: Thu, 08 Sep 2022 03:53:22 +0000
Message-ID: <190236.patch.717ce7ac2c7d@nixpkgs.nixlore.dev>
In-Reply-To: <190236@nixpkgs.nixlore.dev>
References: <190236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190236/commits/717ce7ac2c7d637e3b242a50995a9a411b81ea4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/gam/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/gam/default.nix b/pkgs/tools/admin/gam/default.nix
index 191785dd0308..1b90de1d4674 100644
--- a/pkgs/tools/admin/gam/default.nix
+++ b/pkgs/tools/admin/gam/default.nix
@@ -5,14 +5,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "gam";
-  version = "6.22";
+  version = "6.25";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "GAM-team";
     repo = "gam";
-    rev = "v${version}";
-    sha256 = "sha256-G/S1Rrm+suiy1CTTFLcBGt/QhARL7puHgR65nCxodH0=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-/VmBFMjCkd1xhudlcjYGGv+6tgEsyY/xqQoGdupJvOg=";
   };
 
   sourceRoot = "source/src";
