From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: epub export for nixos-render-docs
Date: Sun, 11 Jun 2023 19:06:54 +0000
Message-ID: <237234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237234
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-render-docs`, the tool to produce the NixOS and Nixpkgs manuals, cannot currently render directly to EPUB.

We can't keep the DocBook toolchain, that currently allows this, around forever. So far we don't know whether the EPUB manuals are very useful to a sufficient number of people, and whether it's worth maintaining them until `nixos-render-docs` can generate them directly, thereby blocking the move away from DocBook.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237234
