From: "Attila Lendvai" <attila@lendvai.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-ethereum: also add clef output, needed by bee
Date: Wed, 16 Jun 2021 09:03:38 +0000
Message-ID: <127060.patch.2373d518a661@nixpkgs.nixlore.dev>
In-Reply-To: <127060@nixpkgs.nixlore.dev>
References: <127060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127060/commits/2373d518a66151331437f8a06e425a0b16238a97
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/go-ethereum.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/blockchains/go-ethereum.nix b/pkgs/applications/blockchains/go-ethereum.nix
index 4310f809bacd..40f6946d1446 100644
--- a/pkgs/applications/blockchains/go-ethereum.nix
+++ b/pkgs/applications/blockchains/go-ethereum.nix
@@ -4,6 +4,7 @@ let
   # A list of binaries to put into separate outputs
   bins = [
     "geth"
+    "clef"
   ];
 
 in buildGoModule rec {
