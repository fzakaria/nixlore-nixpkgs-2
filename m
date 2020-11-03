From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-20.09] Add ghc8102BinaryMinimal to stay within hydra limits on aarch64
Date: Tue, 03 Nov 2020 10:45:50 +0000
Message-ID: <102504.c721039916@nixpkgs.nixlore.dev>
In-Reply-To: <102504@nixpkgs.nixlore.dev>
References: <102504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102504#issuecomment-721039916
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build -f https://github.com/hercules-ci/nixpkgs/archive/minimal-ghc-to-please-hydra-limits.tar.gz ghc
error: --- ThrownError ------------------------------------------------------------------------------------ nix
Package ‘ghc-8.8.4’ in /nix/store/70bs1f100yldwvihsp03lpgsfsklps2b-source/pkgs/development/compilers/ghc/8.8.4.nix:251 is not supported on ‘aarch64-linux’, refusing to evaluate.
```
