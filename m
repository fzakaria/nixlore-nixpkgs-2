From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.LaTeXML: patch shebangs to use full path to perl on darwin
Date: Sat, 28 Nov 2020 21:10:50 +0000
Message-ID: <105271.r540417941@nixpkgs.nixlore.dev>
In-Reply-To: <105271@nixpkgs.nixlore.dev>
References: <105271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105271#pullrequestreview-540417941
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Woops, premature approval.

`bin/latex*` executables fails on linux x64

```
[nix-shell:~/.cache/nixpkgs-review/pr-105271]$ results/perl532Packages.LaTeXML/bin/latexml
/nix/store/93mr9awnj0sb0ca48n1z4ixyyqqrfbbb-coreutils-8.32/bin/env: ‘perl -I/nix/store/03vh3lc5fymqjyck3v3rckbvs36qa74g-perl-5.32.0/lib/perl5/site_perl -I/nix/store/w1kyfhm416v8p8alw5fkd3hxj8d717fv-perl5.32.0-Archive-Zip-1.68/lib/perl5/site_perl -I/nix/st’: No such file or directory
/nix/store/93mr9awnj0sb0ca48n1z4ixyyqqrfbbb-coreutils-8.32/bin/env: use -[v]S to pass options in shebang lines

```
