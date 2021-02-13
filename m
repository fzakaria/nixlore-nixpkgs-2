From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.josepy: 1.6.0 -> 1.7.0
Date: Sat, 13 Feb 2021 23:17:34 +0000
Message-ID: <113047.c778692011@nixpkgs.nixlore.dev>
In-Reply-To: <113047@nixpkgs.nixlore.dev>
References: <113047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113047#issuecomment-778692011
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113047` at 6304d91d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant <https://gist.github.com/06ad7a5463dae36ad50ec6c6a264deb6>

  22 packages built:

- certbot <https://gist.github.com/2ce8420b4cc392a31e5734f4b85473f6> (python38Packages.certbot)
- python37Packages.acme <https://gist.github.com/49f6e4e87e36f1588659f6c5931b4d1e>
- python37Packages.certbot <https://gist.github.com/5fa041c052e045330ad2c570526ee6d6>
- python37Packages.certbot-dns-cloudflare <https://gist.github.com/d35b3b55a73502437259df795a2540fa>
- python37Packages.certbot-dns-rfc2136 <https://gist.github.com/49ea343007d81ff159195111a2544a0b>
- python37Packages.certbot-dns-route53 <https://gist.github.com/6e3eccdd1587fe0968a8acc2b879f6e5>
- python37Packages.hass-nabucasa <https://gist.github.com/da45e0607777a0074de7f74e6d5d970e>
- python37Packages.josepy <https://gist.github.com/cc7d7724aa6da5b4eeb654fac9064cdf>
- python38Packages.acme <https://gist.github.com/095f9f0a62f8fdfaf75ab035b80c29a5>
- python38Packages.certbot-dns-cloudflare <https://gist.github.com/ecc1c438337ceea1656876ca54ea800d>
- python38Packages.certbot-dns-rfc2136 <https://gist.github.com/df6690114a9878b57e640f7a127d429e>
- python38Packages.certbot-dns-route53 <https://gist.github.com/551f4255d515e4c16582dcf693d23c3c>
- python38Packages.hass-nabucasa <https://gist.github.com/8bd659945a72798afb01834e8e95f2c6>
- python38Packages.josepy <https://gist.github.com/db8e85d5bf044540b78a8c942e9fe8b2>
- python39Packages.acme <https://gist.github.com/fa437f88eb343ecbaf66728afbf29ac2>
- python39Packages.certbot <https://gist.github.com/70544b4e5228e72aa70e5cbca2cb5db2>
- python39Packages.certbot-dns-cloudflare <https://gist.github.com/ef6adb1ff4e2c4bd99671591807f90a5>
- python39Packages.certbot-dns-rfc2136 <https://gist.github.com/1347508a7db2cc1891dd8f5c1d5492c7>
- python39Packages.certbot-dns-route53 <https://gist.github.com/7fbb363c07b4a7d64ca1c4bc3999b50c>
- python39Packages.hass-nabucasa <https://gist.github.com/60980878cfac6cf88fd0425c76d35d89>
- python39Packages.josepy <https://gist.github.com/015ae5ac4d3fb7587e70dc272942729d>
- simp_le <https://gist.github.com/178d09e3f78c80d530d6a3f0f122714e>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/josepy/default.nix:41:5:
```
   |
41 |     maintainers = with maintainers; [  ];
   |     ^
```
