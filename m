From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixpkgs manual, doc Python: fix typos in interpreters' table
Date: Thu, 03 Aug 2023 12:37:33 +0000
Message-ID: <246956.patch.2b2ae3698068@nixpkgs.nixlore.dev>
In-Reply-To: <246956@nixpkgs.nixlore.dev>
References: <246956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246956/commits/2b2ae3698068b15c739ec1b020a48475f4dbdd76
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index f57f39538527..016b8c410e50 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -997,7 +997,7 @@ and in this case the `python3` interpreter is automatically used.
 
 ### Interpreters {#interpreters}
 
-| Packages   | Aliases         | Interpeters |
+| Packages   | Aliases         | Interpreters |
 |------------|-----------------|------------|
 | python27   | python2, python | CPython 2.7 |
 | python38   | ` `             | CPython 3.8 |
@@ -1006,7 +1006,7 @@ and in this case the `python3` interpreter is automatically used.
 | python311  | ` `             | CPython 3.11 |
 | python312  | ` `             | CPython 3.12 |
 | pypy27     | pypy2, pypy     | PyPy2.7 |
-| pypy3      | pypy2, pypy     | PyPy2.7 |
+| pypy39     | pypy3           | PyPy 3.9 |
 
 The Nix expressions for the interpreters can be found in
 `pkgs/development/interpreters/python`.
