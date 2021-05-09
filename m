From: "Zach" <zach@hipcreativeinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] remove trailing whitespace
Date: Sun, 09 May 2021 19:10:52 +0000
Message-ID: <122374.patch.2191306284ab@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374/commits/2191306284ab7b83acdc370a885be2f8361c1b42
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/build-mix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index 9fd7bc5089b6..b26001d9ea75 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -64,7 +64,7 @@ let
 
       # Some packages like db_connectionn will use _build/shared instead of
       # honoring the $MIX_ENV variable.
-      for reldir in _build/{$MIX_ENV,shared}/lib/${name}/{src,ebin,priv,include} ; do   
+      for reldir in _build/{$MIX_ENV,shared}/lib/${name}/{src,ebin,priv,include} ; do
         if test -d $reldir ; then
           # Some builds produce symlinks (eg: phoenix priv dircetory). They must
           # be followed with -H flag.
