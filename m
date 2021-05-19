From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 2.4.1 -> 2.5.0
Date: Wed, 19 May 2021 06:12:36 +0000
Message-ID: <123627.c843776940@nixpkgs.nixlore.dev>
In-Reply-To: <123627@nixpkgs.nixlore.dev>
References: <123627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123627#issuecomment-843776940
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123627` at 9d57d41c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- linuxPackages-libre.ena
- linuxPackages_4_4.ena
- linuxPackages_hardkernel_4_14.ena
- linuxPackages_hardkernel_latest.ena
- linuxPackages_latest-libre.ena

  14 packages built successfully:

- linuxPackages.ena (linuxPackages_5_10.ena)
- linuxPackages_4_14.ena
- linuxPackages_4_19.ena
- linuxPackages_4_9.ena
- linuxPackages_5_11.ena (linuxPackages_latest.ena)
- linuxPackages_5_12.ena
- linuxPackages_5_4.ena
- linuxPackages_hardened.ena
- linuxPackages_latest_hardened.ena
- linuxPackages_lqx.ena
- linuxPackages_testing_bcachefs.ena
- linuxPackages_xanmod.ena
- linuxPackages_zen.ena
- tests.trivial

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/os-specific/linux/ena/default.nix:5:3:
```
  |
5 |   name = "ena-${version}-${kernel.version}";
  |   ^
```
Near pkgs/os-specific/linux/ena/default.nix:4:3:
```
  |
4 |   version = "2.5.0";
  |   ^
```
--------

Result of `nixpkgs-review pr 123627` at 9d57d41c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxPackages-libre.ena
- linuxPackages_4_4.ena
- linuxPackages_4_9.ena
- linuxPackages_hardkernel_4_14.ena
- linuxPackages_hardkernel_latest.ena
- linuxPackages_latest-libre.ena
- linuxPackages_testing_bcachefs.ena
- linuxPackages_xanmod.ena

  10 packages built successfully:

- linuxPackages.ena (linuxPackages_5_10.ena)
- linuxPackages_4_14.ena
- linuxPackages_4_19.ena
- linuxPackages_5_11.ena (linuxPackages_latest.ena)
- linuxPackages_5_12.ena
- linuxPackages_5_4.ena
- linuxPackages_hardened.ena
- linuxPackages_latest_hardened.ena
- linuxPackages_lqx.ena
- linuxPackages_zen.ena

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/os-specific/linux/ena/default.nix:5:3:
```
  |
5 |   name = "ena-${version}-${kernel.version}";
  |   ^
```
Near pkgs/os-specific/linux/ena/default.nix:4:3:
```
  |
4 |   version = "2.5.0";
  |   ^
```
