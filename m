From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] nixpkgs manual: doc python: add reference glossary
Date: Tue, 22 Aug 2023 15:44:17 +0000
Message-ID: <250780.patch.46cf6893e424@nixpkgs.nixlore.dev>
In-Reply-To: <250780@nixpkgs.nixlore.dev>
References: <250780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250780/commits/46cf6893e4241d10c9a923a94e163b8be3eb0861
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 78b3559ac014e..d065c3eb0919f 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -2,6 +2,24 @@
 
 ## Reference {#reference}
 
+### Glossary {#python-glossary}
+
+pkgs
+: At root level, it corresponds with all attributes exposed by nixpkgs, e.g. `pkgs = import <nixpkgs>{}`.
+
+${python}
+: Represents a given Python interpreter attribute name. When in doubt, check for valid attribute names from:
+  - the [nixpkgs manual interpreters' table](#interpreters).
+  - <TAB>-completion of `pkgs.pythonInterpreters` in the REPL (`pkgs.pythonInterpreters.<TAB>`).
+  - evaluation of `lib.attrNames pythonInterpreters` in the REPL.
+
+${pypkg}
+: Represents a given Python package attribute name, e.g. `pandas`.
+
+ps
+: stands for nixpkgs python **p**ackage **s**et.
+
+
 ### Interpreters {#interpreters}
 
 | Package    | Aliases         | Interpreter |
