From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python311Packages.cvxpy: build fails
Date: Wed, 15 Feb 2023 17:29:37 +0000
Message-ID: <216506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216506
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

>This version of CVXPY supports Python 3.7 through 3.11, and is our first release that supports Python 3.11.

https://github.com/cvxpy/cvxpy/releases/tag/v1.3.0

The update should fix it.

See full build log with color in terminal:

`curl https://termbin.com/gzbwo`

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A python311Packages.cvxpy`

### Expected behavior
successful building package

### Additional context

nixpkgs master at 28319deb5ab05458d9cd5c7d99e1a24ec2e8fc4b

See also this update PR: https://github.com/NixOS/nixpkgs/pull/199813

It works with python310.

### Notify maintainers

@drewrisinger

@wegank do you want to have a look?

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.8, NixOS, 22.11 (Raccoon), 22.11.2179.0218941ea68`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216506
