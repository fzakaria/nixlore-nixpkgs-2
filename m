From: "Gabriel Fontes" <eu@misterio.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] flavours: remove sha256 prefix from cargo hash
Date: Mon, 28 Jun 2021 21:20:06 +0000
Message-ID: <128558.patch.3f6e18031749@nixpkgs.nixlore.dev>
In-Reply-To: <128558@nixpkgs.nixlore.dev>
References: <128558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128558/commits/3f6e180317497aaa3d781dfe67b7bf8a8b8a10bc
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: fortune <lythe1107@gmail.com>
---
 pkgs/applications/misc/flavours/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/flavours/default.nix b/pkgs/applications/misc/flavours/default.nix
index cc82a85113af..ae5a218f4707 100644
--- a/pkgs/applications/misc/flavours/default.nix
+++ b/pkgs/applications/misc/flavours/default.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ ]
     ++ lib.optionals stdenv.isDarwin [ libiconv ];
 
-  cargoSha256 = "sha256:07hwxhfcbqbwb3hz18w92h1lhdiwwy7abhwpimzx7syyavp4rmn4";
+  cargoSha256 = "07hwxhfcbqbwb3hz18w92h1lhdiwwy7abhwpimzx7syyavp4rmn4";
 
   nativeBuildInputs = [ installShellFiles ];
 
