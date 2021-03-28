From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecasound: unbreak
Date: Sun, 28 Mar 2021 04:27:58 +0000
Message-ID: <117861.c808842632@nixpkgs.nixlore.dev>
In-Reply-To: <117861@nixpkgs.nixlore.dev>
References: <117861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117861#issuecomment-808842632
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117861` at dca6abeb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- yuzu-ea
- yuzu-mainline

  2 packages built successfully:

- ecasound
- ssr

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/audio/ecasound/default.nix:61:3:
```
   |
61 |     description = "Software package designed for multitrack audio processing";
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/ecasound/default.nix:63:5:
```
   |
63 |     homepage = "http://nosignal.fi/ecasound/";
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/ecasound/default.nix:63:5:
```
   |
63 |     homepage = "http://nosignal.fi/ecasound/";
   |     ^
```
