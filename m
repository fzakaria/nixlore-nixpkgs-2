From: "Dmitry Ivankov" <divanorama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mycrypto: 1.7.12 -> 1.7.13
Date: Tue, 12 Jan 2021 18:09:02 +0000
Message-ID: <109135.patch.c249d03341cf@nixpkgs.nixlore.dev>
In-Reply-To: <109135@nixpkgs.nixlore.dev>
References: <109135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109135/commits/c249d03341cf5bcb837e03c2f0f4d22accc63f72
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/mycrypto/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/mycrypto/default.nix b/pkgs/applications/blockchains/mycrypto/default.nix
index 77e603e8380b..b884f044efe0 100644
--- a/pkgs/applications/blockchains/mycrypto/default.nix
+++ b/pkgs/applications/blockchains/mycrypto/default.nix
@@ -4,8 +4,8 @@
 
 let
   pname = "MyCrypto";
-  version = "1.7.12";
-  sha256 = "0zmdmkli9zxygrcvrd4lbi0xqyq32dqlkxby8lsjknj1nd6l26n3";
+  version = "1.7.13";
+  sha256 = "15m21n68lxnz6fxwf1bb3cxg5qi6nrwcnqymiw8s9wizvv575vj7";
   name = "${pname}-${version}";
 
   src = fetchurl {
