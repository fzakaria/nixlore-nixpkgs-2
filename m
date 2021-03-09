From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sofia_sip: 1.13.2 -> 1.13.3
Date: Tue, 09 Mar 2021 18:21:25 +0000
Message-ID: <115577.c794264867@nixpkgs.nixlore.dev>
In-Reply-To: <115577@nixpkgs.nixlore.dev>
References: <115577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115577#issuecomment-794264867
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115577` at b1203f2a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- freeswitch <https://gist.github.com/9a5f9183e13ca6922a8e6259fe95ea2f>
- sofia_sip <https://gist.github.com/a6cb8cea5623049c2f69b00988e6bd4f>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/sofia-sip/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/sofia-sip/default.nix:21:5:
```
   |
21 |     license = licenses.lgpl2;
   |     ^
```
