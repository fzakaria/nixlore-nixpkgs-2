From: "Vieta" <94648307+Quanterm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update yandex-browser default.nix
Date: Sun, 13 Aug 2023 11:06:58 +0000
Message-ID: <248902.patch.c0746dacb651@nixpkgs.nixlore.dev>
In-Reply-To: <248902@nixpkgs.nixlore.dev>
References: <248902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248902/commits/c0746dacb651a7b7242e77789e04e1fc65cc166b
X-GitHub-Login: yVieta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed typo.
---
 pkgs/applications/networking/browsers/yandex-browser/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
index 25a36ea5631c..f407f601c9ac 100644
--- a/pkgs/applications/networking/browsers/yandex-browser/default.nix
+++ b/pkgs/applications/networking/browsers/yandex-browser/default.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation rec {
   src = fetchurl {
     url = "http://repo.yandex.ru/yandex-browser/deb/pool/main/y/${pname}-beta/${pname}-beta_${version}_amd64.deb";
     sha256 = "sha256-0bnfgpqk9pq9pwkh0nnvv2i87iwj50jw8f1974m7gc97cd7yx5j8";
-  
   };
 
   nativeBuildInputs = [
