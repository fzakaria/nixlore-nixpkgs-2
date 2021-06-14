From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlib: 3.3.0 -> 4.1.0
Date: Mon, 14 Jun 2021 03:43:18 +0000
Message-ID: <126799.c860342319@nixpkgs.nixlore.dev>
In-Reply-To: <126799@nixpkgs.nixlore.dev>
References: <126799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126799#issuecomment-860342319
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126799` at 7bee527f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages failed to build:

- armTrustedFirmwareAllwinner <https://gist.github.com/cf1930f1172748ae53937310afd00296>
- armTrustedFirmwareQemu <https://gist.github.com/3dc4146bdd11452d41be33dfcaaa7472>
- armTrustedFirmwareRK3328 <https://gist.github.com/9e7e1114a8e3feea486c99a53a0ab14d>
- armTrustedFirmwareRK3399 <https://gist.github.com/4f46e74a783b6fbacacdb69ab1b99211>
- armTrustedFirmwareS905 <https://gist.github.com/360dde7719ea7c6df9719679c3a510b3>
- ubootBananaPim64 <https://gist.github.com/a942d4a28f8a3fb8216f50801007a4ca>
- ubootNanoPCT4 <https://gist.github.com/39472a7726f25e62abb22b1b2302454c>
- ubootOdroidC2 <https://gist.github.com/cb9903a7fe19b9b86faf4e33bcf94d48>
- ubootOrangePiZeroPlus2H5 <https://gist.github.com/abf38212199bd0fd6774999fffc0caaf>
- ubootPine64 <https://gist.github.com/69f468b7cc4cc7caa4a3338d00dfa028>
- ubootPine64LTS <https://gist.github.com/b8736b9c66cf43f9b2dece9bbf56aa54>
- ubootPinebook <https://gist.github.com/319797532f307522fed33fd2ec7f031d>
- ubootPinebookPro <https://gist.github.com/dd66c8588ce67852eeb192a9dbfcfb7e>
- ubootROCPCRK3399 <https://gist.github.com/55181d12f3f4de2d174b6f473e73855c>
- ubootRock64 <https://gist.github.com/5f95f306c762946b48ca17e224d3bbdc>
- ubootRockPi4 <https://gist.github.com/f8ba5223ab4db53f07df2ced25cd7225>
- ubootRockPro64 <https://gist.github.com/7d489ea3cb20be6c69708191d059cf9e>
- ubootSopine <https://gist.github.com/1cbf172eb50085852a60065653864041>

  1 package built successfully:

- gnuk

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126799` at 7bee527f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- armTrustedFirmwareTools <https://gist.github.com/8c78c96c0287ccb38a8aa95f40c08ed6>
- betaflight <https://gist.github.com/f1462279d2997dd5a15e6c8afd555ada>
- inav <https://gist.github.com/15909dbb3ac6d4b94b2eca6715c1cd1e>

  4 packages built successfully:

- axoloti
- fusee-launcher
- gnuk
- newlib

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/misc/newlib/default.nix:20:3:
```
   |
20 |   configureFlags = [
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/misc/newlib/default.nix:20:3:
```
   |
20 |   configureFlags = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
