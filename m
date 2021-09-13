From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {pv,mosh}: fix on aarch64-darwin
Date: Mon, 13 Sep 2021 03:49:34 +0000
Message-ID: <137605.c917814583@nixpkgs.nixlore.dev>
In-Reply-To: <137605@nixpkgs.nixlore.dev>
References: <137605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137605#issuecomment-917814583
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137605` at 97813ef8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- mosh
- pv
- sanoid

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/pv/default.nix:27:5:
```
   |
27 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
