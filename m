From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] libressl_3_2: add patch for CVE-2021-41581
Date: Sun, 28 Nov 2021 14:24:17 +0000
Message-ID: <142029.c981094326@nixpkgs.nixlore.dev>
In-Reply-To: <142029@nixpkgs.nixlore.dev>
References: <142029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142029#issuecomment-981094326
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142029` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test
- tests.trivial

  18 packages failed to build:

- disnix
- disnixos
- dydisnix
- foundationdb (foundationdb61)
- foundationdb51
- foundationdb52
- foundationdb60
- mydumper
- opensmtpd
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- wasm-pack

  10 packages built:

- acme-client
- catgirl
- dysnomia
- libressl (libressl_3_2)
- lispPackages.nyxt
- netcat
- nyxt
- openntpd (openntpd_nixos)
- pounce
- twa
