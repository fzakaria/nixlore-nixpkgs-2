From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please, update `nixos-unstable` channel, if it is possible - more frequently, so contributors can test and contribute
Date: Mon, 15 Jun 2020 13:35:07 +0000
Message-ID: <90384.c644138826@nixpkgs.nixlore.dev>
In-Reply-To: <90384@nixpkgs.nixlore.dev>
References: <90384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90384#issuecomment-644138826
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing tests isn't the only condition.  Also all builds have to finish, which often takes more time (various non-critical aarch64 builds/tests, etc.).

> See [HowOldIs](http://howoldis.herokuapp.com/) and the [NixOS Wiki](https://nixos.wiki/wiki/Nix_channels) for information on how channel updates progress.

EDIT: and for big nixos-unstable, the evaluation runs once per 24h... because all that CI is quite expensive (mainly the large number of VM tests, and ISOs are space-expensive for the CDN).
