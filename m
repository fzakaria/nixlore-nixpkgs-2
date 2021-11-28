From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: automatically generate completion for haskell packages with optparse-applicative
Date: Sun, 28 Nov 2021 15:02:30 +0000
Message-ID: <147722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147722
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I wonder if it would be possible to autogenerate zsh/bash/fish completions for haskell packages when detecting that optparse-applicative is a direct dependency ?
One could iterate over $out/bin and try to run these commands:
https://github.com/pcapriotti/optparse-applicative#bash-zsh-and-fish-completions

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147722
