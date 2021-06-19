From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netdata: Fix netdata-claim.sh
Date: Sat, 19 Jun 2021 02:45:31 +0000
Message-ID: <127381.c864344657@nixpkgs.nixlore.dev>
In-Reply-To: <127381@nixpkgs.nixlore.dev>
References: <127381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127381#issuecomment-864344657
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127381` at 24d5b050 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- netdata

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/system/netdata/default.nix:92:5:
```
   |
92 |     maintainers = [ ];
   |     ^
```
