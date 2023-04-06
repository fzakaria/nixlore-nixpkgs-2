From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update `nixdoc` in Nixpkgs
Date: Thu, 06 Apr 2023 15:05:25 +0000
Message-ID: <225006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225006
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need not only to bump the package, but to also update the way it's used to produce Nixpkgs documentation, since the new version produces CommonMark, not DocBook.

https://github.com/NixOS/nixpkgs/tree/0bc15605ceb122f6975116015e2fbd153102c7a0/doc/doc-support/lib-function-docs.nix#L11

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225006
