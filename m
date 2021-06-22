From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/38] setup.sh: shellcheck disable=SC2123
Date: Tue, 22 Jun 2021 01:32:59 +0000
Message-ID: <127736.patch.24a5fb271490@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736/commits/24a5fb271490b1a5fd01c5fefdf9da915ddb697b
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/koalaman/shellcheck/wiki/SC2123
---
 pkgs/stdenv/generic/setup.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index b2972bb0728b..12e5e091aac4 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -240,6 +240,7 @@ shopt -s nullglob
 
 
 # Set up the initial path.
+# shellcheck disable=SC2123
 PATH=
 HOST_PATH=
 # shellcheck disable=SC2154
