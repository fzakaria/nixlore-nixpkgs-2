From: "Joseph Lucas" <lucas.jojo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] coding convention
Date: Mon, 04 Oct 2021 12:48:32 +0000
Message-ID: <140477.patch.94df5316ea90@nixpkgs.nixlore.dev>
In-Reply-To: <140477@nixpkgs.nixlore.dev>
References: <140477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140477/commits/94df5316ea9075a80a1530d0e753af2e8e95e36b
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/taler/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
index 516d3081b014..60377ce62d4d 100644
--- a/pkgs/applications/networking/taler/default.nix
+++ b/pkgs/applications/networking/taler/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchurl, curl, gnunet, jansson, libgcrypt, libmicrohttpd
-, qrencode, libsodium, libtool, pkg-config, postgresql, sqlite, autoreconfHook, jinja2, recutils, wget, jq, gettext, texinfo}:
+, qrencode, libsodium, libtool, pkg-config, postgresql, sqlite, autoreconfHook, jinja2, recutils, wget, jq, gettext, texinfo
+}:
 
 let
   gnunet' = gnunet.override { postgresqlSupport = true; };
