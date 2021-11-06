From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] rPackages.flowWorkspace: fix missing zlib dependency
Date: Sat, 06 Nov 2021 00:24:42 +0000
Message-ID: <144820.patch.23b57f2e6a3b@nixpkgs.nixlore.dev>
In-Reply-To: <144820@nixpkgs.nixlore.dev>
References: <144820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144820/commits/23b57f2e6a3b68fb4801a34ef5c22de1f44e21d0
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5e51da3bf423..3ed386888fce 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -599,6 +599,7 @@ let
     RmecabKo = [ pkgs.mecab ];
     PoissonBinomial = [ pkgs.fftw.dev ];
     rrd = [ pkgs.rrdtool ];
+    flowWorkspace = [ pkgs.zlib.dev ];
   };
 
   packagesRequiringX = [
