From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.django_extensions tests fail
Date: Tue, 27 Apr 2021 21:49:07 +0000
Message-ID: <120941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120941
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the build when the mailman module is enabled.

```
$ nix-build -A python3Packages.django_extensions
[...]
=========================== short test summary info ============================
FAILED tests/templatetags/test_syntax_color.py::SyntaxColorTagTests::test_should_colorize_table_with_default_lexer
= 1 failed, 467 passed, 4 skipped, 3 xfailed, 7 xpassed, 237 warnings in 20.79s =

```

Caused by changes in https://github.com/NixOS/nixpkgs/pull/117452

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120941
