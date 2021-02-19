From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 1.9.0 -> 1.10.0
Date: Fri, 19 Feb 2021 16:12:11 +0000
Message-ID: <113699.c782174838@nixpkgs.nixlore.dev>
In-Reply-To: <113699@nixpkgs.nixlore.dev>
References: <113699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113699#issuecomment-782174838
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113699` at 52b8c89f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- librelp <https://gist.github.com/882bca606935723b03a956103cfaf89f>
- rsyslog <https://gist.github.com/5145ac5e6a4caec3d7e81dead7e350d8>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/librelp/default.nix:23:3:
```
   |
23 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/librelp/default.nix:26:5:
```
   |
26 |     license = licenses.gpl2;
   |     ^
```
