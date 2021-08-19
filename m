From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pioneer: 20210203 -> 20210723
Date: Thu, 19 Aug 2021 17:13:19 +0000
Message-ID: <134447.c902092633@nixpkgs.nixlore.dev>
In-Reply-To: <134447@nixpkgs.nixlore.dev>
References: <134447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134447#issuecomment-902092633
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134447` at acc9fd54 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pioneer

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/games/pioneer/default.nix:31:5:
```
   |
31 |     license = with licenses; [
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/games/pioneer/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
