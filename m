From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptopp: run configure.sh before make
Date: Mon, 01 Mar 2021 00:24:15 +0000
Message-ID: <114707.c787556578@nixpkgs.nixlore.dev>
In-Reply-To: <114707@nixpkgs.nixlore.dev>
References: <114707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114707#issuecomment-787556578
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114707` at 5b91e71e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.plasma-vault
- ring-daemon

  10 packages failed to build:

- amule <https://gist.github.com/2162efe77a0468e9f771a9aa19334c7a>
- amuleDaemon <https://gist.github.com/b34912e31ea7fe95c59119375d099370>
- amuleGui <https://gist.github.com/9d865df7c731a5273ad42a4809485190>
- cryfs <https://gist.github.com/30ddff1e049044d39c1aa14801c03e9e>
- cryptopp <https://gist.github.com/b4395a2c9cd34385e9a83bd974c4ce2e>
- libsForQt5.plasma-vault <https://gist.github.com/03f3f814e055998f9796d2adf81b9853> (libsForQt515.plasma-vault ,plasma5Packages.plasma-vault)
- libsForQt514.plasma-vault <https://gist.github.com/49842d996e7039f7d12b5d13cfda95ba>
- megacmd <https://gist.github.com/a5f43ef068fff8d70382a675c8a97c0c>
- megasync <https://gist.github.com/49a9b12e9fde17c34155ff74b1929226>
- rockbox_utility <https://gist.github.com/24bc3e41b34c9bf09536b04f77532108>

  2 suggestions:

- warning: unused-argument

Unused argument: `nasm`.
Near pkgs/development/libraries/crypto++/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, nasm, which
  |                                 ^
```
- warning: unused-argument

Unused argument: `which`.
Near pkgs/development/libraries/crypto++/default.nix:1:39:
```
  |
1 | { lib, stdenv, fetchFromGitHub, nasm, which
  |                                       ^
```
--------

Result of `nixpkgs-review pr 114707` at 5b91e71e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.plasma-vault
- ring-daemon

  8 packages failed to build:

- amule <https://gist.github.com/6b59e56360bf0d3cd0edb51dcf42bd0b>
- amuleDaemon <https://gist.github.com/3105aac2a8164d23aa36b970750c6458>
- amuleGui <https://gist.github.com/b348a03d347979171966522aed1463d3>
- cryfs <https://gist.github.com/c264359dfa8ae9ac145d52aee790a142>
- cryptopp <https://gist.github.com/c4b6d77a779c3071f0052481724e4c2e>
- libsForQt5.plasma-vault <https://gist.github.com/54f422bed8d31c74806b4ea9884f3f3c> (libsForQt515.plasma-vault ,plasma5Packages.plasma-vault)
- libsForQt514.plasma-vault <https://gist.github.com/04f680999efab7bc6cdd864124e99809>
- rockbox_utility <https://gist.github.com/a7a3ac62fcd458c8a7bab68406ca8d75>

  2 suggestions:

- warning: unused-argument

Unused argument: `nasm`.
Near pkgs/development/libraries/crypto++/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, nasm, which
  |                                 ^
```
- warning: unused-argument

Unused argument: `which`.
Near pkgs/development/libraries/crypto++/default.nix:1:39:
```
  |
1 | { lib, stdenv, fetchFromGitHub, nasm, which
  |                                       ^
```
