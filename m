From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mandoc: change OSNAME to Nixpkgs to match groff
Date: Wed, 22 Feb 2023 15:37:02 +0000
Message-ID: <217705.patch.43d5400befbd@nixpkgs.nixlore.dev>
In-Reply-To: <217705@nixpkgs.nixlore.dev>
References: <217705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217705/commits/43d5400befbd0c9dd3b5629de0fac6334fc8f4de
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also

* https://github.com/NixOS/nixpkgs/pull/214307
* https://github.com/NixOS/nixpkgs/pull/213256
---
 pkgs/tools/misc/mandoc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/mandoc/default.nix b/pkgs/tools/misc/mandoc/default.nix
index 96c04c092b04..e8553b7f9e58 100644
--- a/pkgs/tools/misc/mandoc/default.nix
+++ b/pkgs/tools/misc/mandoc/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   configureLocal = ''
     MANPATH_DEFAULT="/run/current-system/sw/share/man"
     MANPATH_BASE="$MANPATH_DEFAULT"
-    OSNAME="NixOS"
+    OSNAME="Nixpkgs"
     PREFIX="$out"
     LD_OHASH="-lutil"
     # Use symlinks instead of hardlinks (more commonly used in nixpkgs)
