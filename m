From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wolfssl: add --enable-writedup configure flag
Date: Mon, 11 Oct 2021 22:14:21 +0000
Message-ID: <141296.patch.1f9783a39bf7@nixpkgs.nixlore.dev>
In-Reply-To: <141296@nixpkgs.nixlore.dev>
References: <141296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141296/commits/1f9783a39bf7f1d90bd0f5cee9a56d3865be397a
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for RPCS3.
---
 pkgs/development/libraries/wolfssl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
index d696961a4eb0..29ad55cacd3a 100644
--- a/pkgs/development/libraries/wolfssl/default.nix
+++ b/pkgs/development/libraries/wolfssl/default.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
     "--enable-all"
     "--enable-base64encode"
     "--enable-pkcs11"
+    "--enable-writedup"
     "--enable-reproducible-build"
     "--enable-tls13"
   ];
