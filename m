From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blockbook: fix commit
Date: Sun, 14 Jun 2020 10:29:16 +0000
Message-ID: <90310.patch.886dacab6dcb@nixpkgs.nixlore.dev>
In-Reply-To: <90310@nixpkgs.nixlore.dev>
References: <90310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90310/commits/886dacab6dcbbd9b7638149ae4a16f17d853305f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: 1000101 <b1000101@pm.me>
---
 pkgs/servers/blockbook/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/blockbook/default.nix b/pkgs/servers/blockbook/default.nix
index 2988df802fbd..4afabb858c38 100644
--- a/pkgs/servers/blockbook/default.nix
+++ b/pkgs/servers/blockbook/default.nix
@@ -15,7 +15,7 @@
 buildGoModule rec {
   pname = "blockbook";
   version = "0.3.4";
-  commit = "b6961ca";
+  commit = "eb4e10a";
 
   src = fetchFromGitHub {
     owner = "trezor";
