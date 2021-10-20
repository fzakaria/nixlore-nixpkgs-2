From: "Milo Gertjejansen" <milo@milogert.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove stray semi-colon
Date: Wed, 20 Oct 2021 01:30:22 +0000
Message-ID: <142277.patch.49189584e78a@nixpkgs.nixlore.dev>
In-Reply-To: <142277@nixpkgs.nixlore.dev>
References: <142277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142277/commits/49189584e78a79d10fbaea337c0e4ced53ea5fe0
X-GitHub-Login: milogert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tt-rss/plugin-feediron/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/tt-rss/plugin-feediron/default.nix b/pkgs/servers/tt-rss/plugin-feediron/default.nix
index 58af915c8508..d7353bf4c439 100644
--- a/pkgs/servers/tt-rss/plugin-feediron/default.nix
+++ b/pkgs/servers/tt-rss/plugin-feediron/default.nix
@@ -29,6 +29,5 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/feediron/ttrss_plugin-feediron";
     maintainers = with maintainers; [ milogert ];
     inherit (tt-rss.meta) platforms;
-    ;
   };
 }
