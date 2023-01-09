From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/ocaml-modules/biniou/default.nix
Date: Mon, 09 Jan 2023 23:38:40 +0000
Message-ID: <209969.patch.e20189a64042@nixpkgs.nixlore.dev>
In-Reply-To: <209969@nixpkgs.nixlore.dev>
References: <209969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209969/commits/e20189a640422951844da8a4b7dee9a601e55e98
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Et7f3 <cadeaudeelie@gmail.com>
(cherry picked from commit 0a390d47c67f06d9dee50c711c95f19595699351)
---
 pkgs/development/ocaml-modules/biniou/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/biniou/default.nix b/pkgs/development/ocaml-modules/biniou/default.nix
index 0304d4bee35b..1bc585191fa1 100644
--- a/pkgs/development/ocaml-modules/biniou/default.nix
+++ b/pkgs/development/ocaml-modules/biniou/default.nix
@@ -5,7 +5,7 @@ buildDunePackage rec {
   version = "1.2.2";
 
   src = fetchurl {
-    url = "https://github.com/mjambon/biniou/releases/download/${version}/biniou-${version}.tbz";
+    url = "https://github.com/ocaml-community/biniou/releases/download/${version}/biniou-${version}.tbz"
     hash = "sha256-i/P/F80Oyy1rbR2UywjvCJ1Eyu+W6brmvmg51Cj6MY8=";
   };
 
