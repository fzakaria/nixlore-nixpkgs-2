From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs manual: python section: comments on interpreters section
Date: Mon, 28 Aug 2023 12:22:49 +0000
Message-ID: <251959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251959
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/d6d7259c5c982d6dec2a1a14a2c47cbe7dfa6d98/doc/languages-frameworks/python.section.md?plain=1#L5-L24

- Missing mention of the attribute `pythonInterpreters.` which returns pypy, python2.X, python3.X and rustpython interpreters.
- Arguably, location of the expressions, should be the first info given in the reference.
- There seems to be more interpreters: rustpython, cosmopolitan, conda? (Sources `[1]` and `[2]`) The section might need extra updates to include them.
- Table should be generated from evaluating Nix code (single source of truth).

## Sources
- `[1]`: https://github.com/NixOS/nixpkgs/tree/4ecab3273592f27479a583fb6d975d4aba3486fe/pkgs/development/interpreters/python
- `[2]`: https://github.com/NixOS/nixpkgs/blob/4ecab3273592f27479a583fb6d975d4aba3486fe/pkgs/development/interpreters/python-cosmopolitan/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251959
