From: "tomprince" <tomprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a way to get the main program of a derivation.
Date: Tue, 07 Sep 2021 21:35:59 +0000
Message-ID: <137032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137032
X-GitHub-Login: tomprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a couple of different ways this is determined:
- `nix run` use `meta.mainProgram` or splits the derivation name
- [`pkgs.testVersion`](https://github.com/NixOS/nixpkgs/blob/a83b9d3a5896d166d8372017f194880ffcd42fd1/pkgs/build-support/trivial-builders.nix#L613) uses `package.meta.mainProgram or package.pname or package.name`

It would be nice if there were a helper to get this value in a consistent way, and perhaps also a way to directly get an absolute path to it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137032
