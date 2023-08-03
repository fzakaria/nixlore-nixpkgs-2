From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixpkgs manual, doc Python: render interpreters in a table
Date: Thu, 03 Aug 2023 12:37:32 +0000
Message-ID: <246956.patch.f73b0f63f175@nixpkgs.nixlore.dev>
In-Reply-To: <246956@nixpkgs.nixlore.dev>
References: <246956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246956/commits/f73b0f63f17595e88094b7f6722bc8139056fedf
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current paragraph presenting Python interpreters is verbose and hinders clarity. The information provided is well suited to be rendered as a table.

Co-authored-by: Shahar "Dawn" Or <mightyiampresence@gmail.com>
---
 doc/languages-frameworks/python.section.md | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 947ce6028659..f57f39538527 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -997,13 +997,18 @@ and in this case the `python3` interpreter is automatically used.
 
 ### Interpreters {#interpreters}
 
-Versions 2.7, 3.8, 3.9, 3.10 and 3.11 of the CPython interpreter are available
-as respectively `python27`, `python38`, `python39`, `python310` and `python311`.
-The aliases `python2` and `python3` correspond to respectively `python27` and
-`python310`. The attribute `python` maps to `python2`. The PyPy interpreters
-compatible with Python 2.7 and 3 are available as `pypy27` and `pypy3`, with
-aliases `pypy2` mapping to `pypy27` and `pypy` mapping to `pypy2`. The Nix
-expressions for the interpreters can be found in
+| Packages   | Aliases         | Interpeters |
+|------------|-----------------|------------|
+| python27   | python2, python | CPython 2.7 |
+| python38   | ` `             | CPython 3.8 |
+| python39   | ` `             | CPython 3.9 |
+| python310  | python3         | CPython 3.10 |
+| python311  | ` `             | CPython 3.11 |
+| python312  | ` `             | CPython 3.12 |
+| pypy27     | pypy2, pypy     | PyPy2.7 |
+| pypy3      | pypy2, pypy     | PyPy2.7 |
+
+The Nix expressions for the interpreters can be found in
 `pkgs/development/interpreters/python`.
 
 All packages depending on any Python interpreter get appended
