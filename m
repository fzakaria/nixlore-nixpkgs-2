From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] particl-core: 0.19.2.20 -> 0.19.2.22
Date: Wed, 10 Aug 2022 22:04:07 +0000
Message-ID: <186000.patch.a7b7f011e530@nixpkgs.nixlore.dev>
In-Reply-To: <186000@nixpkgs.nixlore.dev>
References: <186000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186000/commits/a7b7f011e5309fbdf4708afcb72585e2cbabe141
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/particl-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/particl-core/default.nix b/pkgs/applications/blockchains/particl-core/default.nix
index fb9fc3dc4bac..f2b90b9f8d4a 100644
--- a/pkgs/applications/blockchains/particl-core/default.nix
+++ b/pkgs/applications/blockchains/particl-core/default.nix
@@ -18,13 +18,13 @@ with lib;
 
 stdenv.mkDerivation rec {
   pname = "particl-core";
-  version = "0.19.2.20";
+  version = "0.19.2.22";
 
   src = fetchFromGitHub {
     owner = "particl";
     repo = "particl-core";
     rev = "v${version}";
-    sha256 = "sha256-gvpqOCJTUIhzrNbOaYFftx/G/dO0BCfHAMUrBk6pczc=";
+    sha256 = "sha256-vVkbHTHIuhmvKmq5Y3dy0O6SbLLrwSyHv8pHR2lmfGo=";
   };
 
   nativeBuildInputs = [ pkg-config autoreconfHook ];
