From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocode-gomod: add vendorSha256
Date: Tue, 18 Aug 2020 09:06:49 +0000
Message-ID: <95741.patch.fc9b0725b295@nixpkgs.nixlore.dev>
In-Reply-To: <95741@nixpkgs.nixlore.dev>
References: <95741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95741/commits/fc9b0725b295b7f26e98fbae9a86a8ae3ab4cb53
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gocode-gomod/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/gocode-gomod/default.nix b/pkgs/development/tools/gocode-gomod/default.nix
index dc6abaca5981..01ee2931c998 100644
--- a/pkgs/development/tools/gocode-gomod/default.nix
+++ b/pkgs/development/tools/gocode-gomod/default.nix
@@ -18,6 +18,8 @@ buildGoModule rec {
     sha256 = "YAOYrPPKgnjCErq8+iW0Le51clGBv0MJy2Nnn7UVo/s=";
   };
 
+  vendorSha256 = null;
+
   postInstall = ''
     mv $out/bin/gocode $out/bin/gocode-gomod
   '';
