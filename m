From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/ocaml-modules/biniou/default.nix
Date: Tue, 03 Jan 2023 07:13:15 +0000
Message-ID: <208852.patch.4067729af7cf@nixpkgs.nixlore.dev>
In-Reply-To: <208852@nixpkgs.nixlore.dev>
References: <208852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208852/commits/4067729af7cfe5cc4f1824d2d2cbf906d3b015c8
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Et7f3 <cadeaudeelie@gmail.com>
---
 pkgs/development/ocaml-modules/biniou/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/biniou/default.nix b/pkgs/development/ocaml-modules/biniou/default.nix
index 1bc585191fa1..22d2b643b279 100644
--- a/pkgs/development/ocaml-modules/biniou/default.nix
+++ b/pkgs/development/ocaml-modules/biniou/default.nix
@@ -5,7 +5,7 @@ buildDunePackage rec {
   version = "1.2.2";
 
   src = fetchurl {
-    url = "https://github.com/ocaml-community/biniou/releases/download/${version}/biniou-${version}.tbz"
+    url = "https://github.com/ocaml-community/biniou/releases/download/${version}/biniou-${version}.tbz";
     hash = "sha256-i/P/F80Oyy1rbR2UywjvCJ1Eyu+W6brmvmg51Cj6MY8=";
   };
 
