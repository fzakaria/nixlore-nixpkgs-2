From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Convert contributing + using section from Docbook to CommonMark
Date: Wed, 21 Apr 2021 00:51:04 +0000
Message-ID: <120011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120011
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue tracks the conversion of `/doc/contributing/*` from Docbook to CommonMark per [RFC 72](https://github.com/NixOS/rfcs/blob/master/rfcs/0072-commonmark-docs.md).

If you intend to work on this conversion, please comment below!

## Conversion instructions

1. Comment here that you intend to work on it. (Please also post if you stop working on it.)
1. Checkout a new branch of nixpkgs master.
1. Rename `doc/contributing/*.xml` to `*.section.md`.
1. Convert the contents from Docbook to CommonMark. Follow [conversion best practices](https://github.com/NixOS/nixpkgs/issues/105243). Use existing .md sections for inspiration.
1. Use `nix-build` from the `doc/` folder to build the manual.
1. Preview the manual on your computer at http://0.0.0.0:8000/manual.html after running from doc/ folder:

    `nix-shell -p python3 --run 'python3 -m http.server --directory ./result/share/doc/nixpkgs'`

1. When it looks good, submit a PR and reference this issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120011
