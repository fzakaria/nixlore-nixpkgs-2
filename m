From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yarn2nix: `pkgsCross.aarch64-multiplatform.yarn2nix` fails to build
Date: Sun, 12 Feb 2023 21:12:05 +0000
Message-ID: <216061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216061
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Building `pkgsCross.aarch64-multiplatform.yarn2nix` fails with the following error:

```
error: makeWrapper/makeShellWrapper must be in nativeBuildInputs
… while evaluating the attribute 'shell' of the derivation 'hook' 
… while evaluating the attribute 'nativeBuildInputs' of the derivation 'yarn2nix-1.0.0-x86_64-unknown-linux'
… while evaluating the attribute 'buildCommand' of the derivation 'yarn.nix'
...
```

### Steps To Reproduce
Steps to reproduce the behavior:

1. Checkout the nixpkgs repository and go into the checkout;
1. `nix-build . -A pkgsCross.aarch64-multiplatform.yarn2nix`.

### Expected behavior
This should build and give a working yarn2nix.

### Notify maintainers

None are specified

### Metadata

The reproduction has been confirmed at 469aec905bab3be98838c7eb996ceffb2ea44404.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216061
