From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libofx: 0.10.1 -> 0.10.2
Date: Tue, 27 Apr 2021 06:41:34 +0000
Message-ID: <120827.c827354715@nixpkgs.nixlore.dev>
In-Reply-To: <120827@nixpkgs.nixlore.dev>
References: <120827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120827#issuecomment-827354715
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120827` at ff8c5f06 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- gnucash
- grisbi
- homebank
- kmymoney
- libofx

--------

Result of `nixpkgs-review pr 120827` at ff8c5f06 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- gnucash
- grisbi
- homebank
- kmymoney
- libofx
- skrooge

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libofx/default.nix:25:5:
```
   |
25 |     maintainers = [ ];
   |     ^
```
