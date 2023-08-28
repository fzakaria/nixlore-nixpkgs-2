From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs manual: python section: comments on building packages section
Date: Mon, 28 Aug 2023 12:42:38 +0000
Message-ID: <251963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251963
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/d6d7259c5c982d6dec2a1a14a2c47cbe7dfa6d98/doc/languages-frameworks/python.section.md?plain=1#L41-L73

- The exposition is too indirect. Rewrite in a more direct style. E.g: buildPythonPackage function supports installing from wheel and setuptools.
- Missing documentation about why Python 3.7 and 3.12 are in the source code but not visible through public interfaces.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251963
