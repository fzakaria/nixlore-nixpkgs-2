From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_3_2: init at 3.2.5, libressl_3_1: 3.1.4 -> 3.1.5
Date: Sat, 24 Oct 2020 00:38:59 +0000
Message-ID: <101510.r516142878@nixpkgs.nixlore.dev>
In-Reply-To: <101510@nixpkgs.nixlore.dev>
References: <101510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101510#pullrequestreview-516142878
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

WFM non-nixos linux. No new failures vs latest hydra eval

Result of `nixpkgs-review pr 101510` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  4 packages failed to build:

- foundationdb60
- python27Packages.foundationdb60
- python37Packages.foundationdb60
- python38Packages.foundationdb60

  24 packages built:

- acme-client
- foundationdb (foundationdb61)
- foundationdb51
- foundationdb52
- libressl (libressl_3_2)
- mydumper
- netcat
- openntpd (openntpd_nixos)
- opensmtpd
- pony-corral
- pony-stable
- ponyc
- pounce
- python27Packages.foundationdb51
- python27Packages.foundationdb52
- python27Packages.foundationdb61
- python37Packages.foundationdb51
- python37Packages.foundationdb52
- python37Packages.foundationdb61
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb61
- s6-networking (skawarePackages.s6-networking)
- twa

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
