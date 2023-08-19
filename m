From: "Yt" <happysalada@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Update pkgs/development/python-modules/paddlepaddle/default.nix
Date: Sat, 19 Aug 2023 06:13:33 +0000
Message-ID: <250115.patch.dfaedbb43d4e@nixpkgs.nixlore.dev>
In-Reply-To: <250115@nixpkgs.nixlore.dev>
References: <250115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250115/commits/dfaedbb43d4e0b666dca9d20faafe8e3e9025e7b
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/paddlepaddle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
index 8ee8828c5511..cc998a695215 100644
--- a/pkgs/development/python-modules/paddlepaddle/default.nix
+++ b/pkgs/development/python-modules/paddlepaddle/default.nix
@@ -8,7 +8,7 @@
 , openssl_1_1
 , zlib
 , setuptools
-, cudaSupport ? false
+, cudaSupport ? config.cudaSupport or false
 , cudaPackages_11 ? {}
 # runtime dependencies
 , httpx
