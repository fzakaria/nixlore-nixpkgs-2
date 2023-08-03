From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixpkgs manual, doc Python: get rid of empty block code workaround in interpreters' table
Date: Thu, 03 Aug 2023 12:37:35 +0000
Message-ID: <246956.patch.b80b5c35099f@nixpkgs.nixlore.dev>
In-Reply-To: <246956@nixpkgs.nixlore.dev>
References: <246956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246956/commits/b80b5c35099fca85234334eb9970ec7e05747819
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 59508081ea3d..4d6dd876abd1 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1000,11 +1000,11 @@ and in this case the `python3` interpreter is automatically used.
 | Package    | Aliases         | Interpreter |
 |------------|-----------------|-------------|
 | python27   | python2, python | CPython 2.7 |
-| python38   | ` `             | CPython 3.8 |
-| python39   | ` `             | CPython 3.9 |
+| python38   |                 | CPython 3.8 |
+| python39   |                 | CPython 3.9 |
 | python310  | python3         | CPython 3.10 |
-| python311  | ` `             | CPython 3.11 |
-| python312  | ` `             | CPython 3.12 |
+| python311  |                 | CPython 3.11 |
+| python312  |                 | CPython 3.12 |
 | pypy27     | pypy2, pypy     | PyPy2.7 |
 | pypy39     | pypy3           | PyPy 3.9 |
 
