From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exa failed to build on macOS; problem probably with unicode-collaction
Date: Fri, 14 Oct 2022 07:58:31 +0000
Message-ID: <193092.c1278632183@nixpkgs.nixlore.dev>
In-Reply-To: <193092@nixpkgs.nixlore.dev>
References: <193092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193092#issuecomment-1278632183
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You log show unrelated error:

```
unpacking sources
unpacking source archive /nix/store/4x7qf81140kbmgm6im7gkgp702lajbc8-unicode-collation-0.1.3.2.tar.gz
tar: /nix/store/4x7qf81140kbmgm6im7gkgp702lajbc8-unicode-collation-0.1.3.2.tar.gz: Cannot open: No such file or directory
tar: Error is not recoverable: exiting now
do not know how to unpack source archive /nix/store/4x7qf81140kbmgm6im7gkgp702lajbc8-unicode-collation-0.1.3.2.tar.gz
error: builder for '/nix/store/h7a7vycbrafq4b1cqpcnm9k9bila6j9b-unicode-collation-0.1.3.2.drv' failed with exit code 1;
       last 7 log lines:
       > setupCompilerEnvironmentPhase
       > Build with /nix/store/rdibi4mm6l9r696y0222h4mqvl0126hr-ghc-9.0.2.
       > unpacking sources
       > unpacking source archive /nix/store/4x7qf81140kbmgm6im7gkgp702lajbc8-unicode-collation-0.1.3.2.tar.gz
       > tar: /nix/store/4x7qf81140kbmgm6im7gkgp702lajbc8-unicode-collation-0.1.3.2.tar.gz: Cannot open: No such file or directory
       > tar: Error is not recoverable: exiting now
       > do not know how to unpack source archive /nix/store/4x7qf81140kbmgm6im7gkgp702lajbc8-unicode-collation-0.1.3.2.tar.gz
       For full logs, run 'nix log /nix/store/h7a7vycbrafq4b1cqpcnm9k9bila6j9b-unicode-collation-0.1.3.2.drv'.
error: 1 dependencies of derivation '/nix/store/fyz6j86g745h2ynx6w65l1bmjrvgz033-pandoc-2.17.1.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cij37i59abv46pfmdmvw2f47vzmgd4ib-exa-0.10.1.drv' failed to build
```
and it build correctly now on x86_64-darwin so it seem to be a transient error. Can you retry ?
