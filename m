From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.josepy: 1.8.0 -> 1.9.0
Date: Fri, 10 Sep 2021 21:13:54 +0000
Message-ID: <137252.c917215501@nixpkgs.nixlore.dev>
In-Reply-To: <137252@nixpkgs.nixlore.dev>
References: <137252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137252#issuecomment-917215501
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137252` at 965c6e9f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant <https://gist.github.com/7316b4a7ea7325d31c26baf8a6f7c397>

  16 packages built successfully:

- certbot (python39Packages.certbot)
- certbot-full
- python38Packages.acme
- python38Packages.certbot
- python38Packages.certbot-dns-cloudflare
- python38Packages.certbot-dns-rfc2136
- python38Packages.certbot-dns-route53
- python38Packages.hass-nabucasa
- python38Packages.josepy
- python39Packages.acme
- python39Packages.certbot-dns-cloudflare
- python39Packages.certbot-dns-rfc2136
- python39Packages.certbot-dns-route53
- python39Packages.hass-nabucasa
- python39Packages.josepy
- simp_le

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/josepy/default.nix:41:5:
```
   |
41 |     maintainers = with maintainers; [  ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
