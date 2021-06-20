From: "Graham Fawcett" <graham.fawcett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update doc/languages-frameworks/ocaml.section.md
Date: Sun, 20 Jun 2021 00:16:44 +0000
Message-ID: <127520.patch.3529667a75d0@nixpkgs.nixlore.dev>
In-Reply-To: <127520@nixpkgs.nixlore.dev>
References: <127520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127520/commits/3529667a75d00798eae7ed73cff0d8863e267fd6
X-GitHub-Login: gmfawcett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 doc/languages-frameworks/ocaml.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/ocaml.section.md b/doc/languages-frameworks/ocaml.section.md
index 10f3aaa4b7e6..5ffc23173d6d 100644
--- a/doc/languages-frameworks/ocaml.section.md
+++ b/doc/languages-frameworks/ocaml.section.md
@@ -76,7 +76,7 @@ buildDunePackage rec {
 
   useDune2 = true;
 
-  minimumOCamlVersion = "4.02";
+  minimalOCamlVersion = "4.02";
 
   src = fetchurl {
     url = "https://github.com/flowtype/ocaml-${pname}/releases/download/v${version}/${pname}-v${version}.tbz";
