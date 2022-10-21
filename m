From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/passlib/default.nix
Date: Fri, 21 Oct 2022 15:16:12 +0000
Message-ID: <197077.patch.1d4b6dca92ba@nixpkgs.nixlore.dev>
In-Reply-To: <197077@nixpkgs.nixlore.dev>
References: <197077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197077/commits/1d4b6dca92ba083f866b0e02dbc2e94be67720b6
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 pkgs/development/python-modules/passlib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/passlib/default.nix b/pkgs/development/python-modules/passlib/default.nix
index 3b2618fba705..72892a109539 100644
--- a/pkgs/development/python-modules/passlib/default.nix
+++ b/pkgs/development/python-modules/passlib/default.nix
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     # timming sensitive
     "test_dummy_verify"
   ]
-  # These tests fail because they don't expect native support for these algorithms
+  # These tests fail because they don't expect support for algorithms provided through libxcrypt
   ++ lib.optionals stdenv.isDarwin [
     "test_82_crypt_support"
   ];
