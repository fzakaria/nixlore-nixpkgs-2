From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptodev: 1.11 -> 1.12
Date: Sat, 08 May 2021 11:28:06 +0000
Message-ID: <122182.c835310185@nixpkgs.nixlore.dev>
In-Reply-To: <122182@nixpkgs.nixlore.dev>
References: <122182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122182#issuecomment-835310185
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122182` at f428009a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages-libre.cryptodev
- linuxPackages_hardkernel_4_14.cryptodev
- linuxPackages_hardkernel_latest.cryptodev
- linuxPackages_latest-libre.cryptodev
- linuxPackages_testing_bcachefs.cryptodev
- linuxPackages_xanmod.cryptodev

  2 packages failed to build:

- cryptodev <https://gist.github.com/9a1e71bb54b84a65cabfcebc07fd4427> (linuxPackages_4_9.cryptodev)
- linuxPackages_4_4.cryptodev <https://gist.github.com/393a410d208efd93610cb80ac27f863b>

  9 packages built successfully:

- linuxPackages.cryptodev (linuxPackages_5_10.cryptodev)
- linuxPackages_4_14.cryptodev
- linuxPackages_4_19.cryptodev
- linuxPackages_5_11.cryptodev (linuxPackages_latest.cryptodev)
- linuxPackages_5_4.cryptodev
- linuxPackages_hardened.cryptodev
- linuxPackages_latest_hardened.cryptodev
- linuxPackages_lqx.cryptodev
- linuxPackages_zen.cryptodev

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/cryptodev/default.nix:20:3:
```
   |
20 |   meta = {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122182` at f428009a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.cryptodev
- linuxPackages_hardkernel_4_14.cryptodev
- linuxPackages_hardkernel_latest.cryptodev
- linuxPackages_latest-libre.cryptodev

  13 packages built successfully:

- cryptodev (linuxPackages_4_9.cryptodev)
- linuxPackages.cryptodev (linuxPackages_5_10.cryptodev)
- linuxPackages_4_14.cryptodev
- linuxPackages_4_19.cryptodev
- linuxPackages_4_4.cryptodev
- linuxPackages_5_11.cryptodev (linuxPackages_latest.cryptodev)
- linuxPackages_5_4.cryptodev
- linuxPackages_hardened.cryptodev
- linuxPackages_latest_hardened.cryptodev
- linuxPackages_lqx.cryptodev
- linuxPackages_testing_bcachefs.cryptodev
- linuxPackages_xanmod.cryptodev
- linuxPackages_zen.cryptodev

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/cryptodev/default.nix:20:3:
```
   |
20 |   meta = {
   |   ^
```
