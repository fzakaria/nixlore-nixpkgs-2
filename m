From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: the jupyter package doesn't contain the "jupyter" executable
Date: Wed, 28 Jun 2023 15:42:03 +0000
Message-ID: <240368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240368
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
ls $(nix-build -A jupyter)/bin
jupyter-bundlerextension  jupyter-nbextension  jupyter-notebook  jupyter-serverextension
```
which I find surprising. I had to get `nix shell nixpkgs\#python3Packages.jupyter_core` to get the jupyter binary. 

It's not a big issue but fixing that would be nice

## Technical details

unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240368
