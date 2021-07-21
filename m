From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherrytree: 0.99.38 -> 0.99.39
Date: Wed, 21 Jul 2021 20:44:24 +0000
Message-ID: <130912.c884487087@nixpkgs.nixlore.dev>
In-Reply-To: <130912@nixpkgs.nixlore.dev>
References: <130912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130912#issuecomment-884487087
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130912` at 0e80580b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cherrytree

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/misc/cherrytree/default.nix:65:5:
```
   |
65 |     maintainers = with maintainers; [ ];
   |     ^
```
