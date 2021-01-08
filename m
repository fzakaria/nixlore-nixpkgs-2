From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_3_2: init at 3.2.5, libressl_3_1: 3.1.4 -> 3.1.5
Date: Fri, 08 Jan 2021 08:36:26 +0000
Message-ID: <101510.c756625358@nixpkgs.nixlore.dev>
In-Reply-To: <101510@nixpkgs.nixlore.dev>
References: <101510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101510#issuecomment-756625358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 101510` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- python37Packages.foundationdb51
- python37Packages.foundationdb52
- python37Packages.foundationdb60
- python37Packages.foundationdb61
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61

  3 packages failed to build:

- pony-corral
- pony-stable
- ponyc

  10 packages built:

- acme-client
- disnix
- dydisnix
- dysnomia
- libressl (libressl_3_3)
- libressl_3_1
- netcat
- openntpd (openntpd_nixos)
- s6-networking (skawarePackages.s6-networking)
- twa

Tests fail for ponyc: We should ignore those tests or allow network:
```
**** FAILED: 7 tests, listed below:
**** FAILED: net/TCP.writev
**** FAILED: net/TCP.expect
**** FAILED: net/TCP.expectoverbuffersize
**** FAILED: net/TCPMute
**** FAILED: net/TCPUnmute
**** FAILED: net/TCPThrottle
**** FAILED: net/TCPProxy
```
