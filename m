From: "Luis Aranguren" <mercurytoxic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pivx: Correct homepage
Date: Wed, 11 Nov 2020 01:04:53 +0000
Message-ID: <103376.patch.77127d2f6096@nixpkgs.nixlore.dev>
In-Reply-To: <103376@nixpkgs.nixlore.dev>
References: <103376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103376/commits/77127d2f609646cf136626c5c1a93e8589e178aa
X-GitHub-Login: mercurytoxic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change incorrect homepage from https://www.dash.org to https://pivx.org
---
 pkgs/applications/blockchains/pivx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/pivx.nix b/pkgs/applications/blockchains/pivx.nix
index 16ea2dc43e74..5a59bb4b7de2 100644
--- a/pkgs/applications/blockchains/pivx.nix
+++ b/pkgs/applications/blockchains/pivx.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
       Zero Knowledge cryptography proofs for industry-leading transaction anonymity.
     '';
     license = licenses.mit;
-    homepage = "https://www.dash.org";
+    homepage = "https://pivx.org";
     maintainers = with maintainers; [ wucke13 ];
     platforms = platforms.unix;
   };
