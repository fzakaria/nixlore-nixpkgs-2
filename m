From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] rPackages.RoBMA: fix missing dependency
Date: Mon, 01 Nov 2021 19:21:08 +0000
Message-ID: <144149.patch.92ed7e16b667@nixpkgs.nixlore.dev>
In-Reply-To: <144149@nixpkgs.nixlore.dev>
References: <144149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144149/commits/92ed7e16b6673d0087a5dd988c33605a18a8e972
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1760d1294991..5d1f2e5ab81c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -543,6 +543,7 @@ let
     seqTools = [ pkgs.zlib.dev ];
     seqbias = [ pkgs.zlib.dev ];
     sparkwarc = [ pkgs.zlib.dev ];
+    RoBMA = [ pkgs.jags ];
   };
 
   packagesRequiringX = [
