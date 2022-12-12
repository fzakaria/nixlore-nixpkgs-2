From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "noto-fonts-cjk: switch back to variable font"
Date: Mon, 12 Dec 2022 23:16:26 +0000
Message-ID: <205641.r1214475404@nixpkgs.nixlore.dev>
In-Reply-To: <205641@nixpkgs.nixlore.dev>
References: <205641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205641#pullrequestreview-1214475404
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sigh, I guess this is necessary. Although, based on the Electron version numbers, the Discord public testing build should work. So maybe the alternative is to recommending installing the PTB build.

Of course then there are still [the people](https://discourse.nixos.org/t/noto-fonts-cjk-font-look-too-thin-on-nixos-22-05-and-kde-plasma/19528) complaining that the OTF is too thin. I think the only solution is to switch the main Noto font and the CJK at the same time so that the font is uniformly thin, or to always provide the TTF. Or maybe it is a KDE bug and there is some weight setting that is not getting applied.

Reviewed-by: Mathnerd314 <Mathnerd314@users.noreply.github.com>
