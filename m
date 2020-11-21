From: "toastal" <toastal@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_julia-mono_0.022_=E2=86=92_0.027?=
Date: Sat, 21 Nov 2020 09:06:55 +0000
Message-ID: <104477.patch.f9084a3051ae@nixpkgs.nixlore.dev>
In-Reply-To: <104477@nixpkgs.nixlore.dev>
References: <104477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104477/commits/f9084a3051aeae4095544321a5dbeb967f3a82bf
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/julia-mono/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/julia-mono/default.nix b/pkgs/data/fonts/julia-mono/default.nix
index 8774913c83cc..d6cdc7066b21 100644
--- a/pkgs/data/fonts/julia-mono/default.nix
+++ b/pkgs/data/fonts/julia-mono/default.nix
@@ -1,11 +1,11 @@
 { lib, fetchzip }:
 
 let
-  version = "0.022";
+  version = "0.027";
 in fetchzip {
   name = "JuliaMono-${version}";
   url = "https://github.com/cormullion/juliamono/releases/download/v${version}/JuliaMono.zip";
-  sha256 = "sha256-/MVT6n842sSiuPZNYxN3q1vn6yvMvmcTEDyvAd2GikA=";
+  sha256 = "1ds7blvmf09rvkf7chfirjbnmcfq63av4dzv62kyynwd3km9cszb";
 
   postFetch = ''
     mkdir -p $out/share/fonts/truetype
