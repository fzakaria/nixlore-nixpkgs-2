From: "coolneng" <akasroua@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] HDF5Array: fix build
Date: Fri, 05 Nov 2021 13:13:51 +0000
Message-ID: <144744.patch.6220ede0457e@nixpkgs.nixlore.dev>
In-Reply-To: <144744@nixpkgs.nixlore.dev>
References: <144744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144744/commits/6220ede0457ef353b10d8f0183ebc5c914e3682d
X-GitHub-Login: hexop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 264969c8c118..12be37fd251f 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -309,6 +309,7 @@ let
     gert = [ pkgs.libgit2 ];
     haven = with pkgs; [ libiconv zlib.dev ];
     h5vc = [ pkgs.zlib.dev ];
+    HDF5Array = [ pkgs.zlib.dev ];
     HiCseg = [ pkgs.gsl ];
     imager = [ pkgs.x11 ];
     iBMQ = [ pkgs.gsl ];
