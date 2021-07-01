From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.parsedatetime: skip impure tests
Date: Thu, 01 Jul 2021 02:37:30 +0000
Message-ID: <128781.c871866701@nixpkgs.nixlore.dev>
In-Reply-To: <128781@nixpkgs.nixlore.dev>
References: <128781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128781#issuecomment-871866701
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128781` at 9d1e212d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages failed to build:

- bonfire <https://gist.github.com/bf5808981d6aae721e6bb20108c2c641>
- certbot <https://gist.github.com/6e854692b762da73ef1b429e9893d975> (python38Packages.certbot)
- csvkit <https://gist.github.com/f54520ffc87075884abe33c7bd547554>
- gcalcli <https://gist.github.com/850a8d976f0cf0d94b5bf4119ea6bfa6>
- jrnl <https://gist.github.com/42a535dcc85e59b3076933589959b682>
- python38Packages.agate <https://gist.github.com/2635591847727f4fec0138c8918224ba>
- python38Packages.agate-dbf <https://gist.github.com/5894748e54299d20ec960d69556e5c92>
- python38Packages.agate-excel <https://gist.github.com/0bd6242afa65b2b0444a102637ba0873>
- python38Packages.agate-sql <https://gist.github.com/4e3e867befe4a19f830194557e894d59>
- python38Packages.certbot-dns-cloudflare <https://gist.github.com/3b504a1020aa1179b777981d74c4c2ae>
- python38Packages.certbot-dns-rfc2136 <https://gist.github.com/fb6d6986a48c325f2f72d4bd41d9d6b8>
- python38Packages.certbot-dns-route53 <https://gist.github.com/8957f3b54c29f11d8454a9ebbd4793a0>
- python38Packages.parsedatetime <https://gist.github.com/85b98931ed9d500e07b6c8c63a5d1b64>
- python39Packages.agate <https://gist.github.com/94b13dc1533192f8f7944e47c19464d3>
- python39Packages.agate-dbf <https://gist.github.com/702198f1736d1ba09ec699ccb39806a3>
- python39Packages.agate-excel <https://gist.github.com/5223bbbdd421d9f0fe3e9a692586e8fa>
- python39Packages.agate-sql <https://gist.github.com/f138be90797d323ec8427ba5a517cc24>
- python39Packages.certbot <https://gist.github.com/abe79f0e384f6e4ef885cf2e987bf02d>
- python39Packages.certbot-dns-cloudflare <https://gist.github.com/5beb469efc685e81f9bccc91eb84c13f>
- python39Packages.certbot-dns-rfc2136 <https://gist.github.com/5e8433c12947bc5ab14b5a40b5623005>
- python39Packages.certbot-dns-route53 <https://gist.github.com/db46db9feba6457e2237bba2acda322b>
- python39Packages.parsedatetime <https://gist.github.com/978b488b5f71c6899ecd482671955d7d>
- todoman <https://gist.github.com/1fd9eaa9682b70ec5edd1150cd7f12b5>
- vcsi <https://gist.github.com/422d9909632c37fee49d341dce2c735f>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/parsedatetime/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128781` at 9d1e212d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages failed to build:

- bonfire <https://gist.github.com/fe45589019f638ddac880aad95f333b4>
- certbot <https://gist.github.com/6b447fcc34cdf87a0e4d95dbc929ecfb> (python38Packages.certbot)
- certbot-full <https://gist.github.com/9047260c5a273daff4f71ec0b8f1db11>
- csvkit <https://gist.github.com/2425dce12bc4d17d124f7396b72878e7>
- gcalcli <https://gist.github.com/376fc346f9518b35de5ada1d2f8dc34a>
- jrnl <https://gist.github.com/03f0713b54fb45d7ecbf1ecee0eb7aa6>
- python38Packages.agate <https://gist.github.com/0817ffd49cf0a85c148f07227c289a8f>
- python38Packages.agate-dbf <https://gist.github.com/e872cfa300ade23ab05221ea6085f068>
- python38Packages.agate-excel <https://gist.github.com/37e501a6bc0147aa48c6227be44f0781>
- python38Packages.agate-sql <https://gist.github.com/53eecfe04df29c845170cde15cf19ad5>
- python38Packages.certbot-dns-cloudflare <https://gist.github.com/a6547d3c0799a1efc6fe8a38f0c8e516>
- python38Packages.certbot-dns-rfc2136 <https://gist.github.com/b8fe899511557d8bfaf1f8f474ab1d17>
- python38Packages.certbot-dns-route53 <https://gist.github.com/5a66f6a74d48c874bae306072b90fe26>
- python38Packages.parsedatetime <https://gist.github.com/1024b382fbdd2762dd4301741ab38365>
- python39Packages.agate <https://gist.github.com/454aa51e9c178a3b01bf29ab98195a12>
- python39Packages.agate-dbf <https://gist.github.com/eaaac7f7b9bf7b121cc11b623878dfb2>
- python39Packages.agate-excel <https://gist.github.com/c8b6978a7a133bdff46293d26cf808b6>
- python39Packages.agate-sql <https://gist.github.com/80f680fb954c3ea240b7aa67ce4a0a3f>
- python39Packages.certbot <https://gist.github.com/3b29446caecaad24e9ccb2c1d6b35189>
- python39Packages.certbot-dns-cloudflare <https://gist.github.com/174b76361181d4aaf301c3083c3ceed7>
- python39Packages.certbot-dns-rfc2136 <https://gist.github.com/1ee6ceee3172506ecdcf66e692d4705d>
- python39Packages.certbot-dns-route53 <https://gist.github.com/99a78ca5f567279fe5b42d4bdac96407>
- python39Packages.parsedatetime <https://gist.github.com/d4caf41a0a6f544f1cb4ede784c2349f>
- todoman <https://gist.github.com/d74294e577c20344585115898a36de6f>
- vcsi <https://gist.github.com/d3328258d704658f09b87edec4d13434>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/parsedatetime/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
