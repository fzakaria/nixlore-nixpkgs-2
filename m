From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perldevel: 5.35.0 -> 5.35.3, perl.perl-cross: 1.3.6 -> 01c176ac0
Date: Wed, 25 Aug 2021 16:55:12 +0000
Message-ID: <135671.c905708530@nixpkgs.nixlore.dev>
In-Reply-To: <135671@nixpkgs.nixlore.dev>
References: <135671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135671#issuecomment-905708530
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135671` at 57b7e413 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- perldevel

  3 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/interpreters/perl/default.nix:23:5:
```
   |
23 |     name = "perl-${version}";
   |     ^
```
Near pkgs/development/interpreters/perl/default.nix:21:12:
```
   |
21 |     inherit version;
   |            ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/4xs1xyj8728yvh9y5v6ji819kwgfy2fv-gcc-wrapper-10.3.0' doesn't match anything in file '/nix/store/mr8vfdddc0r3nsjzq87im4q6zh1wysbm-perl-5.35.3/lib/perl5/5.35.3/x86_64-linux-thread-multi/Config_heavy.pl'
Near pkgs/development/interpreters/perl/default.nix:164:0:
```
    |
164 |       description = "The standard implementation of the Perl 5 programmming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/s8ym5w2iimkyp0z1k2xgx6nrcgja06jf-perl-5.35.3-man' doesn't match anything in file '/nix/store/mr8vfdddc0r3nsjzq87im4q6zh1wysbm-perl-5.35.3/lib/perl5/5.35.3/x86_64-linux-thread-multi/Config_heavy.pl'
Near pkgs/development/interpreters/perl/default.nix:164:0:
```
    |
164 |       description = "The standard implementation of the Perl 5 programmming language";
    | ^
```
--------

Result of `nixpkgs-review pr 135671` at 57b7e413 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- perldevel

  3 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/interpreters/perl/default.nix:23:5:
```
   |
23 |     name = "perl-${version}";
   |     ^
```
Near pkgs/development/interpreters/perl/default.nix:21:12:
```
   |
21 |     inherit version;
   |            ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/6v68kjn0ih1am041bhxaykq5gb5s3fq2-gcc-wrapper-9.3.0' doesn't match anything in file '/nix/store/yn8q99zknv1q7ighf6w1xl9spmk1ik59-perl-5.35.3/lib/perl5/5.35.3/aarch64-linux-thread-multi/Config_heavy.pl'
Near pkgs/development/interpreters/perl/default.nix:164:0:
```
    |
164 |       description = "The standard implementation of the Perl 5 programmming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/4559908ss64b46visj48ipwl1vr384hd-perl-5.35.3-man' doesn't match anything in file '/nix/store/yn8q99zknv1q7ighf6w1xl9spmk1ik59-perl-5.35.3/lib/perl5/5.35.3/aarch64-linux-thread-multi/Config_heavy.pl'
Near pkgs/development/interpreters/perl/default.nix:164:0:
```
    |
164 |       description = "The standard implementation of the Perl 5 programmming language";
    | ^
```
