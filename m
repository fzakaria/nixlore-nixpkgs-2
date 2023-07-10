From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Mon, 10 Jul 2023 18:08:17 +0000
Message-ID: <225503.c1629458925@nixpkgs.nixlore.dev>
In-Reply-To: <225503@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#issuecomment-1629458925
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, lisp depends on *gzip* being in PATH to run properly. It should be added to the lisp wrapper, if there is one.
```
failed 'texindy --version' (exit code: 1)
  > xindy release: unknown
  > texindy script version: 1.13
  > xindy script version: 1.18
  > /nix/store/nikv5nk3k5y2p1z5dsk2j0y95lafccbh-clisp-2.49/lib/clisp-2.49/base/lisp.run: initialization file `/nix/store/scp5wb93l788x7lw2vfkhp5mn8hydkyh-texlive-xindy.bin-2022/lib/xindy/xindy.mem' was not created by this version of CLISP runtime
failed 'xindy --version' (exit code: 1)
```
