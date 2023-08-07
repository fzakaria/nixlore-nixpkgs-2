From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.purs-tidy: add meta.mainProgram
Date: Mon, 07 Aug 2023 16:49:48 +0000
Message-ID: <247768.patch.a7645f2cd2f3@nixpkgs.nixlore.dev>
In-Reply-To: <247768@nixpkgs.nixlore.dev>
References: <247768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247768/commits/a7645f2cd2f3b8c78087f29f5204f1c61ef8b641
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/main-programs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
index a406e28b45a9..d9d52c777b45 100644
--- a/pkgs/development/node-packages/main-programs.nix
+++ b/pkgs/development/node-packages/main-programs.nix
@@ -64,6 +64,7 @@
   postcss-cli = "postcss";
   prettier = "prettier";
   purescript-psa = "psa";
+  purs-tidy = "purs-tidy";
   react-native-cli = "react-native";
   react-tools = "jsx";
   remod-cli = "remod";
