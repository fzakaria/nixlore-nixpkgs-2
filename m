From: "Shyim" <github@shyim.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] varnish: unmark as broken on darwin
Date: Thu, 13 Oct 2022 13:10:51 +0000
Message-ID: <195809.patch.e822d7b434c8@nixpkgs.nixlore.dev>
In-Reply-To: <195809@nixpkgs.nixlore.dev>
References: <195809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195809/commits/e822d7b434c85412e5bb634a6bad2177e49ceed4
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/varnish/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 37705cc689de..b57a3a6b5ad7 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -38,7 +38,6 @@ let
       outputs = [ "out" "dev" "man" ];
 
       meta = with lib; {
-        broken = stdenv.isDarwin;
         description = "Web application accelerator also known as a caching HTTP reverse proxy";
         homepage = "https://www.varnish-cache.org";
         license = licenses.bsd2;
