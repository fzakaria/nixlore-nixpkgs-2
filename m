From: "Thomas Marchand" <thomas.marchand@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] crypto-org-wallet 0.1.0 -> 0.1.1
Date: Wed, 24 Mar 2021 18:00:45 +0000
Message-ID: <117497.patch.c0819c14cd3b@nixpkgs.nixlore.dev>
In-Reply-To: <117497@nixpkgs.nixlore.dev>
References: <117497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117497/commits/c0819c14cd3b66e704847b458dde37105af9034a
X-GitHub-Login: Th0rgal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/crypto-org-wallet.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/crypto-org-wallet.nix b/pkgs/applications/blockchains/crypto-org-wallet.nix
index f24bf9f0db01..688698bd31b1 100644
--- a/pkgs/applications/blockchains/crypto-org-wallet.nix
+++ b/pkgs/applications/blockchains/crypto-org-wallet.nix
@@ -2,13 +2,13 @@
 
 let
   pname = "chain-desktop-wallet";
-  version = "0.0.24";
+  version = "0.1.1";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url =
       "https://github.com/crypto-com/${pname}/releases/download/v${version}/${name}-x86_64.AppImage";
-    sha256 = "1v66hzikpww5mw563i16v9hp6320cxpyydigm6div7jbmw6n326h";
+    sha256 = "12076hf8dlz0hg1pb2ixwlslrh8gi6s1iawnvhnn6vz4jmjvq356";
   };
 
   appimageContents = appimageTools.extractType2 { inherit name src; };
