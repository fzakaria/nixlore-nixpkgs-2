From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perl.perl-cross-src: 2021-03-21 -> 1.3.6
Date: Thu, 03 Jun 2021 16:31:18 +0000
Message-ID: <125182.r675496802@nixpkgs.nixlore.dev>
In-Reply-To: <125182@nixpkgs.nixlore.dev>
References: <125182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125182#pullrequestreview-675496802
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

```
$ $(nix-build -A pkgsCross.aarch64-multiplatform.perldevel)/bin/perl -V | head
Summary of my perl5 (revision 5 version 35 subversion 0) configuration:
   
  Platform:
    osname=linux
    osvers=current
    archname=aarch64-linux

```

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
