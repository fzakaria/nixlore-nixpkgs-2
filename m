From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] tpm-fido: fix version date
Date: Fri, 07 Aug 2026 01:26:04 +0000
Message-ID: <550063.patch.044c1d7bbffc@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/044c1d7bbffcc08d45991aa94df6d16bf2732cfb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260807012604.b-cLSj8kX68B4JqfcLJ64J9M1T-X-61za4KLVwRXnns@z>

https://github.com/psanford/tpm-fido/commit/5f8828b82b58f9badeed65718fca72bc31358c5c was made at 2023-06-22
---
 pkgs/by-name/tp/tpm-fido/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tp/tpm-fido/package.nix b/pkgs/by-name/tp/tpm-fido/package.nix
index 8fd67b27d920..c3a9a5cd7675 100644
--- a/pkgs/by-name/tp/tpm-fido/package.nix
+++ b/pkgs/by-name/tp/tpm-fido/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule {
   pname = "tpm-fido";
-  version = "0-unstable-2024-10-30";
+  version = "0-unstable-2023-06-22";
 
   src = fetchFromGitHub {
     owner = "psanford";
