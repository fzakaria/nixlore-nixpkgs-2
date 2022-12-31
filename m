From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] urbit: remove trailing whitespaces
Date: Sat, 31 Dec 2022 11:16:48 +0000
Message-ID: <208483.patch.80c68cee3523@nixpkgs.nixlore.dev>
In-Reply-To: <208483@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483/commits/80c68cee35231b27aa04bc1693b961e5cf50378e
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/fetch-github-lfs.nix | 2 +-
 pkgs/misc/urbit/softfloat3.nix       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/urbit/fetch-github-lfs.nix b/pkgs/misc/urbit/fetch-github-lfs.nix
index a7f782a70537..5f82a7b1d55d 100644
--- a/pkgs/misc/urbit/fetch-github-lfs.nix
+++ b/pkgs/misc/urbit/fetch-github-lfs.nix
@@ -86,7 +86,7 @@ let
 
       header "download lfs data from remote"
 
-      # Pozor/Achtung: the href contains credential and signature information, 
+      # Pozor/Achtung: the href contains credential and signature information,
       # so we avoid echoing it to stdout/err.
       "''${curl[@]}" -s --output "$out" "$href"
     '';
diff --git a/pkgs/misc/urbit/softfloat3.nix b/pkgs/misc/urbit/softfloat3.nix
index cae76a36620d..4b45b7b55a45 100644
--- a/pkgs/misc/urbit/softfloat3.nix
+++ b/pkgs/misc/urbit/softfloat3.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
   '';
 
   preBuild = ''
-    cd build/Linux-x86_64-GCC 
+    cd build/Linux-x86_64-GCC
   '';
 
   installPhase = ''
