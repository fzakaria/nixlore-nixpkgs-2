From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] units: 2.21 -> 2.22
Date: Thu, 02 Mar 2023 13:38:21 +0000
Message-ID: <190261.c1451879384@nixpkgs.nixlore.dev>
In-Reply-To: <190261@nixpkgs.nixlore.dev>
References: <190261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190261#issuecomment-1451879384
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Release is just a bug fix release (see below for changelog)
- Builds ok
- Basic unit conversions ok
- Can verify that definitions of `Rinfinity` and `hartree` are different, as listed in the changelogs

# nixpkgs-review

Result of `nixpkgs-review pr 190261` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- octavePackages.vrml

  2 packages built:

- octavePackages.miscellaneous
- units

# changelog

Version 2.22 - 4 September 2022 (bug fix release)
* Fixed bug: segfault on inverse conversions of tables in verbose moden
* Added support for ExchangeRate-API in units_cur
* Minor unit definition fixes and updates, including updates to
  planetary data and a change in Rinfinity and hartree to increase accuracy.
* Do not update currency.units at build
