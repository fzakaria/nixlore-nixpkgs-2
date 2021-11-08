From: "Guillaume Girol" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update doc/languages-frameworks/ocaml.section.md
Date: Mon, 08 Nov 2021 19:22:14 +0000
Message-ID: <145100.patch.ceefc8dff120@nixpkgs.nixlore.dev>
In-Reply-To: <145100@nixpkgs.nixlore.dev>
References: <145100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145100/commits/ceefc8dff120c3b3dbe210ccaadb79d70b52f2df
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 doc/languages-frameworks/ocaml.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
index 6b30f72c1ba9..f937e26ad937 100644
--- a/doc/languages-frameworks/ocaml.section.md
+++ b/doc/languages-frameworks/ocaml.section.md
@@ -13,7 +13,7 @@ For example:
 ```nix
 let
  pkgs = import <nixpkgs> {};
- # choose the ocaml version you want below
+ # choose the ocaml version you want to use
  ocamlPackages = pkgs.ocaml-ng.ocamlPackages_4_12;
 in
 pkgs.mkShell {
