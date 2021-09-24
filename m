From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perldevel: 5.35.3 -> 5.35.4, perl.perl-cross: 01c176ac0 -> 393821c7
Date: Fri, 24 Sep 2021 14:05:35 +0000
Message-ID: <139326.c926652936@nixpkgs.nixlore.dev>
In-Reply-To: <139326@nixpkgs.nixlore.dev>
References: <139326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139326#issuecomment-926652936
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139326` at 937d22aa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
substituteStream(): WARNING: pattern '/nix/store/0sqbi0agffx7fvzgr4zvr3zk1l6kdnr4-gcc-wrapper-10.3.0' doesn't match anything in file '/nix/store/zygi9r4x44bqz15ckj8858mdaj5ws6bz-perl-5.35.4/lib/perl5/5.35.4/x86_64-linux-thread-multi/Config_heavy.pl'
Near pkgs/development/interpreters/perl/default.nix:166:0:
```
    |
166 |       description = "The standard implementation of the Perl 5 programmming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/3hj89hyn8k9vjxzxck0gf6bzd5zvidwb-perl-5.35.4-man' doesn't match anything in file '/nix/store/zygi9r4x44bqz15ckj8858mdaj5ws6bz-perl-5.35.4/lib/perl5/5.35.4/x86_64-linux-thread-multi/Config_heavy.pl'
Near pkgs/development/interpreters/perl/default.nix:166:0:
```
    |
166 |       description = "The standard implementation of the Perl 5 programmming language";
    | ^
```
--------

Result of `nixpkgs-review pr 139326` at 937d22aa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
substituteStream(): WARNING: pattern '/nix/store/6k7kwgaphfvjhajal76kihxigs7glx2x-gcc-wrapper-9.3.0' doesn't match anything in file '/nix/store/7g7k5js2b5h8cv7xc76bra19s6ww9y7l-perl-5.35.4/lib/perl5/5.35.4/aarch64-linux-thread-multi/Config_heavy.pl'
Near pkgs/development/interpreters/perl/default.nix:166:0:
```
    |
166 |       description = "The standard implementation of the Perl 5 programmming language";
    | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/qf8y16pyr9ggdwdrd809w1npn8dcg1pv-perl-5.35.4-man' doesn't match anything in file '/nix/store/7g7k5js2b5h8cv7xc76bra19s6ww9y7l-perl-5.35.4/lib/perl5/5.35.4/aarch64-linux-thread-multi/Config_heavy.pl'
Near pkgs/development/interpreters/perl/default.nix:166:0:
```
    |
166 |       description = "The standard implementation of the Perl 5 programmming language";
    | ^
```
