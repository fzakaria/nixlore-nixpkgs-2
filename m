From: "Have a good time" <i@niconiconi.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdlib: 1.7.10 -> 1.7.12
Date: Tue, 28 Dec 2021 08:42:20 +0000
Message-ID: <152428.patch.c9dd091137ec@nixpkgs.nixlore.dev>
In-Reply-To: <152428@nixpkgs.nixlore.dev>
References: <152428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152428/commits/c9dd091137ec5362db4a9a68bf31b44fe088d4dc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tdlib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
index c1040c942ce4..089fd70f19d5 100644
--- a/pkgs/development/libraries/tdlib/default.nix
+++ b/pkgs/development/libraries/tdlib/default.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation rec {
   pname = "tdlib";
-  version = "1.7.10";
+  version = "1.7.12";
 
   src = fetchFromGitHub {
     owner = "tdlib";
     repo = "td";
     # https://github.com/tdlib/td/issues/1790
-    rev = "a53cb30e99f937cfd64e0266fa558785a184a553";
-    sha256 = "FX+66JRsigauLq2JLx0InWiedGeQJ9+ox+D/Bqik9ik=";
+    rev = "a69030239c53951db8a1b0af6408f24d63f5dcb7";
+    sha256 = "tqytmjij79YzvBP1abbA/Oavx28mvEGESn39b3HYAMg=";
   };
 
   buildInputs = [ gperf openssl readline zlib ];
