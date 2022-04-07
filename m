From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clib: remove hardeningDisable fortify
Date: Thu, 07 Apr 2022 09:37:38 +0000
Message-ID: <167668.patch.b3b25b82463b@nixpkgs.nixlore.dev>
In-Reply-To: <167668@nixpkgs.nixlore.dev>
References: <167668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167668/commits/b3b25b82463bdba6606da3f4e08509735229901a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/clib/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/package-management/clib/default.nix b/pkgs/tools/package-management/clib/default.nix
index aac1b8d6000e..34399a78c5dc 100644
--- a/pkgs/tools/package-management/clib/default.nix
+++ b/pkgs/tools/package-management/clib/default.nix
@@ -11,8 +11,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-AzPpGwtZemKX2r/XKyNTJ+lVwU1QUxkB2OywtCwTAWs=";
   };
 
-  hardeningDisable = [ "fortify" ];
-
   makeFlags = [ "PREFIX=$(out)" ];
 
   buildInputs = [ curl ];
