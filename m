From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/networking/webwormhole/default.nix
Date: Wed, 24 Feb 2021 19:18:33 +0000
Message-ID: <114269.patch.70e969bf8c98@nixpkgs.nixlore.dev>
In-Reply-To: <114269@nixpkgs.nixlore.dev>
References: <114269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114269/commits/70e969bf8c98cad6525f7fef212b709c3b040a82
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/webwormhole/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/webwormhole/default.nix b/pkgs/tools/networking/webwormhole/default.nix
index efb7f0196360..8fbaf3159a22 100644
--- a/pkgs/tools/networking/webwormhole/default.nix
+++ b/pkgs/tools/networking/webwormhole/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "webwormhole";
-  version = "git-2021-01-16";
+  version = "unstable-2021-01-16";
 
   src = fetchFromGitHub {
     owner = "saljam";
