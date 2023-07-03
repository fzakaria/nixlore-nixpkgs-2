From: "Paul Haerle" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/security/passage/default.nix
Date: Mon, 03 Jul 2023 14:22:17 +0000
Message-ID: <241293.patch.9d4559f8437f@nixpkgs.nixlore.dev>
In-Reply-To: <241293@nixpkgs.nixlore.dev>
References: <241293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241293/commits/9d4559f8437f07df3f54237cd3e950648eb858ea
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/tools/security/passage/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/passage/default.nix b/pkgs/tools/security/passage/default.nix
index fab7fe8e8d56..57e01fe39c54 100644
--- a/pkgs/tools/security/passage/default.nix
+++ b/pkgs/tools/security/passage/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
     sha256 = "1val8wl9kzlxj4i1rrh2iiyf97w9akffvr0idvbkdb09hfzz4lz8";
   };
 
-  patches = lib.optional stdenv.isDarwin [
+  patches = [
     (substituteAll {
       src = ./darwin-getopt-path.patch;
       GETOPT = "${getopt}/bin/getopt";
