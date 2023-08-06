From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] quictls: add changelog to meta
Date: Sun, 06 Aug 2023 16:21:24 +0000
Message-ID: <247537.patch.618500728e74@nixpkgs.nixlore.dev>
In-Reply-To: <247537@nixpkgs.nixlore.dev>
References: <247537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247537/commits/618500728e74a62e1d1df9a6898821702de0c19f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/quictls/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/quictls/default.nix b/pkgs/development/libraries/quictls/default.nix
index 59f394bc7fee..e1a00b9ed4cf 100644
--- a/pkgs/development/libraries/quictls/default.nix
+++ b/pkgs/development/libraries/quictls/default.nix
@@ -163,6 +163,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://quictls.github.io";
     description = "TLS/SSL and crypto library with QUIC APIs";
+    changelog = "https://github.com/quictls/openssl/blob/${src.rev}/CHANGES.md";
     license = licenses.openssl;
     platforms = platforms.all;
     maintainers = with maintainers; [ izorkin ];
