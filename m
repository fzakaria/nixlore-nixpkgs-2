From: "Shyim" <github@shyim.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] varnish: unmark as broken on darwin
Date: Thu, 13 Oct 2022 13:22:25 +0000
Message-ID: <195811.patch.4f88c33205d5@nixpkgs.nixlore.dev>
In-Reply-To: <195811@nixpkgs.nixlore.dev>
References: <195811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195811/commits/4f88c33205d578e2ef69c9c4d123825b099888ba
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/varnish/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 26ab8ac6d8d3..5332897221f2 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -41,7 +41,6 @@ let
       };
 
       meta = with lib; {
-        broken = stdenv.isDarwin;
         description = "Web application accelerator also known as a caching HTTP reverse proxy";
         homepage = "https://www.varnish-cache.org";
         license = licenses.bsd2;
