From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: 3.4.0 -> 3.4.1, libressl_3_2: 3.2.5 -> 3.2.7, fix generated pkg-config files
Date: Mon, 01 Nov 2021 15:38:44 +0000
Message-ID: <142232.c956341427@nixpkgs.nixlore.dev>
In-Reply-To: <142232@nixpkgs.nixlore.dev>
References: <142232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142232#issuecomment-956341427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 142232` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test
- tests.trivial

  1 package failed to build and are new build failure:

- timedoctor: log was empty

31 packages built:

- acme-client
- catgirl
- disnix
- disnixos
- dydisnix
- dysnomia
- foundationdb (foundationdb61)
- foundationdb51
- foundationdb52
- foundationdb60
- libressl (libressl_3_4)
- libressl_3_2
- lispPackages.nyxt
- mydumper
- netcat
- notemap
- nyxt
- openntpd (openntpd_nixos)
- opensmtpd
- pounce
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- telescope
- twa
- wasm-pack

---

timedoctor failure is related to gpgme failing over remote building.
