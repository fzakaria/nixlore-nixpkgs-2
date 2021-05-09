From: "Zach" <zach@hipcreativeinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] db_connection only has three n's
Date: Sun, 09 May 2021 19:10:53 +0000
Message-ID: <122374.patch.235df706b63f@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374/commits/235df706b63fbded0bd3439ae763cdfdcf4b2b23
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/build-mix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index b26001d9ea75..7e19f19a093f 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -62,7 +62,7 @@ let
       # builder functions like buildRebar3 and buildErlangMk.
       mkdir -p "$out/lib/erlang/lib/${name}-${version}"
 
-      # Some packages like db_connectionn will use _build/shared instead of
+      # Some packages like db_connection will use _build/shared instead of
       # honoring the $MIX_ENV variable.
       for reldir in _build/{$MIX_ENV,shared}/lib/${name}/{src,ebin,priv,include} ; do
         if test -d $reldir ; then
