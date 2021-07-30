From: "sayanarijit" <sayanarijit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xplr: 0.14.4 -> 0.14.5
Date: Fri, 30 Jul 2021 01:08:44 +0000
Message-ID: <132009.c889556601@nixpkgs.nixlore.dev>
In-Reply-To: <132009@nixpkgs.nixlore.dev>
References: <132009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132009#issuecomment-889556601
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/sayanarijit/.cache/nixpkgs-review/pr-132009/build.nix
error: builder for '/nix/store/sfy037q4k3q407gx93wrhbg0x526pfh6-xplr-0.14.5.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling mlua v0.6.2
       >    Compiling tinytemplate v1.2.1
       >    Compiling ansi-to-tui v0.3.0
       >    Compiling criterion v0.3.5
       >    Compiling xplr v0.14.5 (/build/xplr-0.14.5.tar.gz)
       > error: failed to write /build/rustc6F2hzc/lib.rmeta: No space left on device (os error 28)
       >
       > error: could not compile `xplr`
       >
       > To learn more, run the command again with --verbose.
       For full logs, run 'nix log /nix/store/sfy037q4k3q407gx93wrhbg0x526pfh6-xplr-0.14.5.drv'.
       note: build failure may have been caused by lack of free disk space
error: 1 dependencies of derivation '/nix/store/kgyjg99a5n0bxipvq1y2b7b3vlmxv96l-review-shell.drv' failed to build
```
