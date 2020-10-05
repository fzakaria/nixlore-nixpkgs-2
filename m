From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlsort: init at 1.01
Date: Mon, 05 Oct 2020 05:21:34 +0000
Message-ID: <99606.c703402289@nixpkgs.nixlore.dev>
In-Reply-To: <99606@nixpkgs.nixlore.dev>
References: <99606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99606#issuecomment-703402289
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Fails on `darwin x64`, `shortenPerlShebang $out/bin/xmlsort` is likely needed.

```
$ bin/xmlsort 
zsh: /nix/store/gh8lgp7kc6fbr6hk57m58lkin92sjsmp-perl5.32.0-XML-Filter-Sort-1.01/bin/xmlsort: bad interpreter: /nix/store/rqpmnkzxh5kgiykg9ff9v9n467g3i2r1-perl-5.32.0/bin/perl -w -I/nix/store/rqpmnkzxh5kgiykg9ff9v9n467g3i2r1-perl-5.32.0/: exec format error

```
