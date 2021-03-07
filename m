From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cairocffi: 1.1.0 -> 1.2.0
Date: Sun, 07 Mar 2021 01:33:22 +0000
Message-ID: <115305.c792147638@nixpkgs.nixlore.dev>
In-Reply-To: <115305@nixpkgs.nixlore.dev>
References: <115305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115305#issuecomment-792147638
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115305` at 35453bdf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- mirage-im <https://gist.github.com/1739ba9ce5f29bfe6b1f041b9b14bcf3>
- python38Packages.cairosvg <https://gist.github.com/ab895e6bb9ae32b855fcc386cb66421c>
- python38Packages.pygal <https://gist.github.com/65eb1fa5b42546d61fd78c2ef8341515>
- python38Packages.weasyprint <https://gist.github.com/e10fa915434aa52be98d518e04180a51>
- xml2rfc <https://gist.github.com/535ebcda85675ec9f5f96eac3268c29f> (python38Packages.xml2rfc)
- python39Packages.cairosvg <https://gist.github.com/007f2ea09d78e9d22bf838536ea3c330>
- python39Packages.pygal <https://gist.github.com/806594777656e68016f60c2761476d13>
- sourcehut.metasrht <https://gist.github.com/8640a72a1e99b9ec52ca60a723f729af>

  9 packages built:

- python38Packages.cairocffi <https://gist.github.com/f8ef886812dc68d67bd74bed46f7a264>
- python38Packages.graphite-web <https://gist.github.com/916b73682e6e293659a2c7c3c3c92bc4>
- python38Packages.graphite_api <https://gist.github.com/632a4ca5ba1905654ac6fa9276cba7cf>
- python38Packages.influxgraph <https://gist.github.com/b0ea60aebfc9828c0f6ca7687ef6157b>
- python39Packages.cairocffi <https://gist.github.com/6c7f0f658193478ac82abb5f3bc6a2ea>
- python39Packages.graphite-web <https://gist.github.com/ed9513f42df32a57f7bc50dc69c32502>
- python39Packages.graphite_api <https://gist.github.com/745d472dbe7ede95d9d8008eff0b5862>
- python39Packages.influxgraph <https://gist.github.com/037592652fd6b9d36249a3a78cfdffc2>
- qtile <https://gist.github.com/7a1d22b6e2fb638dbbb15eec0398afc0>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/cairocffi/generic.nix:48:5:
```
   |
48 |     maintainers = with maintainers; [];
   |     ^
```
--------

Result of `nixpkgs-review pr 115305` at 35453bdf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- mirage-im <https://gist.github.com/e269c6feef2bb65e6026cd63f144ffc1>
- python38Packages.cairosvg <https://gist.github.com/f17e10252533cf239fd2511bfc82a9e4>
- python38Packages.pygal <https://gist.github.com/2cd116b5a46a8fb7697850838968b8b6>
- python38Packages.weasyprint <https://gist.github.com/a323aaaf4aec81105c8330413359d677>
- xml2rfc <https://gist.github.com/f585a5593c47895487014e0557c446a4> (python38Packages.xml2rfc)
- python39Packages.cairosvg <https://gist.github.com/123e8d3e6d49d145da478058cf3dc36a>
- python39Packages.pygal <https://gist.github.com/b3fe3aaed38f32df356895bf4ff1ef40>
- sourcehut.metasrht <https://gist.github.com/fe2b385384a89c88618e35e9e86c9b87>

  9 packages built:

- python38Packages.cairocffi <https://gist.github.com/e2de978ce9ce955b0883ed5a94ebce41>
- python38Packages.graphite-web <https://gist.github.com/da1613ba2759a5a142c9c6f6bb27cf14>
- python38Packages.graphite_api <https://gist.github.com/502ca9f4c432f0fa993b5235e231d1db>
- python38Packages.influxgraph <https://gist.github.com/f25fdf55b85606a0b4c96193e177a09f>
- python39Packages.cairocffi <https://gist.github.com/07a7f3bf5b770ba66b530ea335a8a0c7>
- python39Packages.graphite-web <https://gist.github.com/b7c51fd5496d75c5d727f9b2d4f20751>
- python39Packages.graphite_api <https://gist.github.com/4563582eb1ce2c0f0617012862debac6>
- python39Packages.influxgraph <https://gist.github.com/2cd1b72b0ec81e2d7c19dfa5166bbb55>
- qtile <https://gist.github.com/6099e65d8c64a71102d9ad74a65ef591>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/cairocffi/generic.nix:48:5:
```
   |
48 |     maintainers = with maintainers; [];
   |     ^
```
