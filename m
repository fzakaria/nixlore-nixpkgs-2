From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] libnop: fix version date
Date: Fri, 07 Aug 2026 01:26:22 +0000
Message-ID: <550063.patch.b4f2fec12f90@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/b4f2fec12f90eafd47bb28e1e2bfd8e9903aa857
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/luxonis/libnop/commit/ab842f51dc2eb13916dc98417c2186b78320ed10 was made at 2022-04-09
---
 pkgs/by-name/li/libnop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libnop/package.nix b/pkgs/by-name/li/libnop/package.nix
index c626e0833fc8..6d8c3def4a57 100644
--- a/pkgs/by-name/li/libnop/package.nix
+++ b/pkgs/by-name/li/libnop/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnop";
-  version = "0-unstable-2022-09-04";
+  version = "0-unstable-2022-04-09";
 
   src = fetchFromGitHub {
     owner = "luxonis";
