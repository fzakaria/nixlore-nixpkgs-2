From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sockdump: unstable-2022-05-27 -> unstable-2022-10-12
Date: Wed, 12 Oct 2022 14:21:21 +0000
Message-ID: <195668.patch.f3cdcef7a03c@nixpkgs.nixlore.dev>
In-Reply-To: <195668@nixpkgs.nixlore.dev>
References: <195668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195668/commits/f3cdcef7a03c36fa02b3c7af1620353380cdbe1f
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/mechpen/sockdump/issues/15.
---
 pkgs/tools/networking/sockdump/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/sockdump/default.nix b/pkgs/tools/networking/sockdump/default.nix
index 1a9186646651..db9edba0b229 100644
--- a/pkgs/tools/networking/sockdump/default.nix
+++ b/pkgs/tools/networking/sockdump/default.nix
@@ -2,13 +2,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "sockdump";
-  version = "unstable-2022-05-27";
+  version = "unstable-2022-10-12";
 
   src = fetchFromGitHub {
     owner = "mechpen";
     repo = pname;
-    rev = "4bb689933f253d4f58c8bb81b992cc883068e873";
-    hash = "sha256-B2ob4k29kgPA4JMtwr0Ma7vQeDRHL/vTFAJxhdS8ShA=";
+    rev = "005dcb056238c2e37ff378aef27c953208ffa08f";
+    hash = "sha256-X8PIUDxlcdPoD7+aLDWzlWV++P3mmu52BwY7irhypww=";
   };
 
   propagatedBuildInputs = [ bcc ];
