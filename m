From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corefonts: set pname
Date: Wed, 27 Oct 2021 14:09:57 +0000
Message-ID: <143165.patch.6e7c66ec1ed3@nixpkgs.nixlore.dev>
In-Reply-To: <143165@nixpkgs.nixlore.dev>
References: <143165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143165/commits/6e7c66ec1ed374a7f37566a54d1468d1f3761fea
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/corefonts/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/corefonts/default.nix b/pkgs/data/fonts/corefonts/default.nix
index c37d3251a9dc..4b4772699cd1 100644
--- a/pkgs/data/fonts/corefonts/default.nix
+++ b/pkgs/data/fonts/corefonts/default.nix
@@ -25,7 +25,8 @@ let
 in
 
 stdenv.mkDerivation {
-  name = "corefonts-1";
+  pname = "corefonts";
+  version = "1";
 
   exes = map ({name, sha256}: fetchurl {
     url = "mirror://sourceforge/corefonts/${name}32.exe";
