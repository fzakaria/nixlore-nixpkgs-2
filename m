From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] universal-ctags: bump to p5.9.20210124.0 from git tags
Date: Sat, 30 Jan 2021 16:45:32 +0000
Message-ID: <111216.c770242003@nixpkgs.nixlore.dev>
In-Reply-To: <111216@nixpkgs.nixlore.dev>
References: <111216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111216#issuecomment-770242003
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 111216` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- global
- universal-ctags
```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/tom/.cache/nixpkgs-review/pr-111216-1/build.nix
error: --- Error --- nix-daemon
builder for '/nix/store/49f4p158nqdpdk305r7b508g36w3z54i-universal-ctags-5.9.20210124.0.drv' failed with exit code 2; last 10 log lines:
  stderr                                                      passed

  Failed tests
  ============================================================
  lregex-kind-letter/stdout-compare
  lregex-kind-letter/stderr-compare
  lregex-kind-name/stdout-compare
  lregex-kind-name/stderr-compare

  make: *** [Makefile:6038: tmain] Error 1
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/x0pv4kabvzld8z77ir35cfb7s1z8ch5i-global-6.6.5.drv' failed to build
error: --- Error ----------------------------------------------------------------------------------------- nix
2 dependencies of derivation '/nix/store/w80ib4kn7wm3zavbkvvzsh18iw8fhlcj-env.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/111216

2 packages failed to build:
global universal-ctags

error: --- Error ----------------------------------------------------------------------------------------- nix
build log of '/nix/store/x0pv4kabvzld8z77ir35cfb7s1z8ch5i-global-6.6.5.drv' is not available
$ nix-shell /home/tom/.cache/nixpkgs-review/pr-111216-1/shell.nix
```
