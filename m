From: "Adam Joseph" <54836058+amjoseph-nixpkgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] Update pkgs/development/tools/misc/binutils/default.nix
Date: Sun, 28 Aug 2022 09:29:56 +0000
Message-ID: <188587.patch.5af5661a3a99@nixpkgs.nixlore.dev>
In-Reply-To: <188587@nixpkgs.nixlore.dev>
References: <188587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188587/commits/5af5661a3a99a9f54b2bd81678561c1cbbf2a622
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/misc/binutils/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 3e6938dbaebd..7579eec5769e 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -79,6 +79,7 @@ stdenv.mkDerivation {
     # serves as a regression test to ensure that there are no
     # dependency cycles preventing it from being used in even the
     # earliest stages of stdenv bootstrapping.
+    #./0001-Revert-libtool.m4-fix-nm-BSD-flag-detection.patch
     (fetchpatch {
       # Breaks nm BSD flag detection
       name = "0001-Revert-libtool.m4-fix-nm-BSD-flag-detection.patch";
