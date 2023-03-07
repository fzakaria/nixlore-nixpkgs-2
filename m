From: "Brandon Owen" <brandon.owen@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add git dependency to tiledb default.nix
Date: Tue, 07 Mar 2023 03:22:32 +0000
Message-ID: <219922.patch.baba68afed55@nixpkgs.nixlore.dev>
In-Reply-To: <219922@nixpkgs.nixlore.dev>
References: <219922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219922/commits/baba68afed559f334e075aa297749e65a91ebb9a
X-GitHub-Login: umeat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tiledb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/tiledb/default.nix b/pkgs/development/libraries/tiledb/default.nix
index a84b1a4ed7db..5a7c439bf0fd 100644
--- a/pkgs/development/libraries/tiledb/default.nix
+++ b/pkgs/development/libraries/tiledb/default.nix
@@ -11,6 +11,7 @@
 , openssl
 , boost
 , libpqxx
+, git
 , clang-tools
 , catch2
 , python3
@@ -58,6 +59,7 @@ stdenv.mkDerivation rec {
     openssl
     boost
     libpqxx
+    git
   ];
 
   # emulate the process of pulling catch down
