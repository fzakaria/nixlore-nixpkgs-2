From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certbot: 1.13.0 -> 1.14.0
Date: Sat, 10 Apr 2021 08:16:54 +0000
Message-ID: <118965.c817098998@nixpkgs.nixlore.dev>
In-Reply-To: <118965@nixpkgs.nixlore.dev>
References: <118965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118965#issuecomment-817098998
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118965` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.hass-nabucasa
- python39Packages.hass-nabucasa

  10 packages built:

- certbot (python38Packages.certbot)
- python38Packages.acme
- python38Packages.certbot-dns-cloudflare
- python38Packages.certbot-dns-rfc2136
- python38Packages.certbot-dns-route53
- python39Packages.acme
- python39Packages.certbot
- python39Packages.certbot-dns-cloudflare
- python39Packages.certbot-dns-rfc2136
- python39Packages.certbot-dns-route53

Curiously, `python38Packages.hass-nabucasa.x86_64-darwin` was failing on Hydra before, but `python39Packages.hass-nabucasa.x86_64-darwin` was not. (EDIT: The failures are caused by the `snitun` dependency, where some tests fail.)

Tested `certbot --help`, works.
