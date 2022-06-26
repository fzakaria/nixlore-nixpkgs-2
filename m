From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gitignoreSource` fails with `nix/master` with flakes due to "The path ~/.gitconfig can not be resolved in pure mode"
Date: Sun, 26 Jun 2022 10:26:57 +0000
Message-ID: <179172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179172
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using `gitignoreSource` in a flake with a very recent nix built from `master` it fails with an error:

> error: the path '~/.gitconfig' can not be resolved in pure mode

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run github:nixos/nix/49c4a37 -- build github:nerdypepper/statix/v0.5.6`
2. see it fail

### Expected behavior

No failure

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179172
