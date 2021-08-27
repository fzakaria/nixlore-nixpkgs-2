From: "sayanarijit" <sayanarijit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xplr: 0.14.5 -> 0.14.6
Date: Fri, 27 Aug 2021 05:12:25 +0000
Message-ID: <135861.c906931062@nixpkgs.nixlore.dev>
In-Reply-To: <135861@nixpkgs.nixlore.dev>
References: <135861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135861#issuecomment-906931062
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't run nixpkgs-review this time because of the following error (even after `nix-collect-garbage -d`)

```
error: builder for '/nix/store/1d6350y1vl9jgl5jd6v9j8qpjlld3h0w-xplr-0.14.6.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling assert_cmd v2.0.0
       >    Compiling mlua v0.6.2
       >    Compiling ansi-to-tui v0.4.0
       >    Compiling tinytemplate v1.2.1
       >    Compiling criterion v0.3.5
       >    Compiling xplr v0.14.6 (/build/xplr-0.14.6.tar.gz)
       > LLVM ERROR: IO failure on output stream: No space left on device
       > error: could not compile `xplr`
       >
       > To learn more, run the command again with --verbose.
       For full logs, run 'nix log /nix/store/1d6350y1vl9jgl5jd6v9j8qpjlld3h0w-xplr-0.14.6.drv'.
       note: build failure may have been caused by lack of free disk space
error: 1 dependencies of derivation '/nix/store/77nzsw099bwpydjad9bja8kxp93z0nsw-review-shell.drv' failed to build
```

But `nix-env -i -f . -A xplr` works fine.
