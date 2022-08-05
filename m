From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.38 -> 2.39
Date: Fri, 05 Aug 2022 22:05:54 +0000
Message-ID: <185297.c1206971295@nixpkgs.nixlore.dev>
In-Reply-To: <185297@nixpkgs.nixlore.dev>
References: <185297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185297#issuecomment-1206971295
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] libbfd

Will need a libbfd fix as well. Will look in detail tomorrow. Switching to draft meanwhile.

```
       > patching file bfd/Makefile.am
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file bfd/Makefile.am.rej
       > patching file bfd/Makefile.in
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file bfd/Makefile.in.rej
       For full logs, run 'nix log /nix/store/8h4mfxwgsh0sh0wyg79yghw1bkakxg08-libbfd-2.39.drv'.
```
