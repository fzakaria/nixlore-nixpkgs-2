From: "Graham Fawcett" <graham.fawcett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update doc/languages-frameworks/ocaml.section.md
Date: Sun, 20 Jun 2021 00:16:42 +0000
Message-ID: <127520.patch.5a35b63c0735@nixpkgs.nixlore.dev>
In-Reply-To: <127520@nixpkgs.nixlore.dev>
References: <127520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127520/commits/5a35b63c0735f83bca5a1f3e04f033a45b3eda41
X-GitHub-Login: gmfawcett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 doc/languages-frameworks/ocaml.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
index 0633032140b8..cf33dd4b50a6 100644
--- a/doc/languages-frameworks/ocaml.section.md
+++ b/doc/languages-frameworks/ocaml.section.md
@@ -43,7 +43,7 @@ buildDunePackage rec {
   version = "0.15.0";
   useDune2 = true;
 
-  minimumOCamlVersion = "4.04";
+  minimalOCamlVersion = "4.04";
 
   src = fetchFromGitHub {
     owner  = "inhabitedtype";
