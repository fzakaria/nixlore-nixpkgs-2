From: "Kid" <44045911+kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fnm: fix `cargoSha256`
Date: Mon, 29 Nov 2021 03:06:55 +0000
Message-ID: <147798.patch.01ce58cd7561@nixpkgs.nixlore.dev>
In-Reply-To: <147798@nixpkgs.nixlore.dev>
References: <147798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147798/commits/01ce58cd75612e4d5ededf4c1c20a4bfff8868b5
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fnm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/fnm/default.nix b/pkgs/development/tools/fnm/default.nix
index 8f1d6c6b17dc..70bebf37c924 100644
--- a/pkgs/development/tools/fnm/default.nix
+++ b/pkgs/development/tools/fnm/default.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = lib.optionals stdenv.isDarwin [ Security ];
 
-  cargoSha256 = "sha256-VMhGT4uvQSS0T90s7Yy/TPZhflzHL67ZUDAUmHEMkxc=";
+  cargoSha256 = "sha256-Mq1SzAZa05tglcwW6fvT1khVwqA3hRzFjouWLNMWgOk=";
 
   doCheck = false;
 
