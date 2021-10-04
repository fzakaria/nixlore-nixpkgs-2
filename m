From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/compilers/bigloo/default.nix
Date: Mon, 04 Oct 2021 19:53:02 +0000
Message-ID: <140521.patch.5e8df93155f1@nixpkgs.nixlore.dev>
In-Reply-To: <140521@nixpkgs.nixlore.dev>
References: <140521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140521/commits/5e8df93155f1f2caa30330a5d5c5d501c1133bed
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/bigloo/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/bigloo/default.nix b/pkgs/development/compilers/bigloo/default.nix
index 4ef4ac91c633..d61d34276a30 100644
--- a/pkgs/development/compilers/bigloo/default.nix
+++ b/pkgs/development/compilers/bigloo/default.nix
@@ -16,8 +16,7 @@ stdenv.mkDerivation rec {
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.ApplicationServices
     libunistring
-  ]
-  ;
+  ];
 
   propagatedBuildInputs = [ gmp ];
 
