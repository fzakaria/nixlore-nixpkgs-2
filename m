From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libofx: 0.10.0 -> 0.10.1
Date: Wed, 03 Mar 2021 04:11:51 +0000
Message-ID: <114934.c789413868@nixpkgs.nixlore.dev>
In-Reply-To: <114934@nixpkgs.nixlore.dev>
References: <114934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114934#issuecomment-789413868
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114934` at bc6a8f62 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- gnucash <https://gist.github.com/bce007ae3e4538725c7fb95e5f8a876a>
- grisbi <https://gist.github.com/b3d58c8effc4494e9ee4996ee3070d9e>
- homebank <https://gist.github.com/22bf8cdd397f1a10fae27c6a297c97c6>
- kmymoney <https://gist.github.com/2377ac8e67d151d2d5e0a60e999e6e26>
- libofx <https://gist.github.com/28b588c08e3dbda4c1fc44f791d31b00>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libofx/default.nix:25:5:
```
   |
25 |     maintainers = [ ];
   |     ^
```
