From: "Honza Cibulka" <honza@datastory.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: added pycryptodome Python package
Date: Thu, 13 Jan 2022 14:58:29 +0000
Message-ID: <154896.patch.d1c70dc13797@nixpkgs.nixlore.dev>
In-Reply-To: <154896@nixpkgs.nixlore.dev>
References: <154896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154896/commits/d1c70dc13797d7fbf5ddced6c546434ac31bcdb7
X-GitHub-Login: datastory
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pycryptodome Python package needed for running DeDRM Plugin.
---
 pkgs/applications/misc/calibre/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index ba3de9a63aac..1d6af843e2fd 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -111,6 +111,7 @@ mkDerivation rec {
       setuptools
       zeroconf
       jeepney
+      pycryptodome
       # the following are distributed with calibre, but we use upstream instead
       odfpy
     ] ++ lib.optional (unrarSupport) unrardll
