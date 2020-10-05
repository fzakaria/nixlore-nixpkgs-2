From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlsort: init at 1.01
Date: Mon, 05 Oct 2020 05:42:13 +0000
Message-ID: <99606.c703409032@nixpkgs.nixlore.dev>
In-Reply-To: <99606@nixpkgs.nixlore.dev>
References: <99606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99606#issuecomment-703409032
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nicely spotted, fixed. 

The commit to master e6b6f2109ff36fc3f7d6c0f046d3c14915c41d6c does not appear to have fixed this issue on darwin. Can you open a PR for this instead?

```
$ nix-build -A perlPackages.XMLFilterSort

Appending installation info to /nix/store/jfqr7q5innmd71dw8gsrknb3p9hiqqrp-perl5.32.0-XML-Filter-Sort-1.01/lib/perl5/5.32.0/darwin-thread-multi-2level/perllocal.pod
/nix/store/8h5awvnjzp0rgkby7s8fgzqg011mpzh7-stdenv-darwin/setup: line 89: shortenPerlShebang: command not found
builder for '/nix/store/4a3x3spyd4nissq7s8g1mr6flbmk8yrs-perl5.32.0-XML-Filter-Sort-1.01.drv' failed with exit code 127
error: build of '/nix/store/4a3x3spyd4nissq7s8g1mr6flbmk8yrs-perl5.32.0-XML-Filter-Sort-1.01.drv' failed
```
