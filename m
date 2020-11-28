From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] EXPERIMENTAL: replace bash with oil
Date: Sat, 28 Nov 2020 21:48:16 +0000
Message-ID: <105233.c735294604@nixpkgs.nixlore.dev>
In-Reply-To: <105233@nixpkgs.nixlore.dev>
References: <105233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105233#issuecomment-735294604
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A perl
these 2 derivations will be built:
  /nix/store/wmfabvifpi3ckzm0r125c1j22wpdd1dk-stdenv-linux.drv
  /nix/store/s6s8rz8fwbxjnpgnwjxchg8s112rs0pk-perl-5.32.0.drv
warning: unknown setting 'extra-sandbox-paths'
building '/nix/store/wmfabvifpi3ckzm0r125c1j22wpdd1dk-stdenv-linux.drv'...
error: --- Error --- nix-daemon
output '/nix/store/mn1zxrxvk2m2fmpq5sq0snpizjqsjlr8-stdenv-linux' is not allowed to refer to the following paths:
  /nix/store/6a1vdcysqv997m920i793iigwnrpmhrn-oil-0.8.4
  /nix/store/8dpaz0i0cz6p4cnjfmvdvh959zqrc0jq-readline-6.3p08
  /nix/store/ddak93ycd54x6m5d6mp5sl6m4x0rgc39-ncurses-6.2
error: --- Error ------------------------------------------------------------------- nix-build
1 dependencies of derivation '/nix/store/s6s8rz8fwbxjnpgnwjxchg8s112rs0pk-perl-5.32.0.drv' failed to build
```
