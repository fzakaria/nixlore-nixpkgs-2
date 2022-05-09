From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-cjk: does not display correctly since #166600
Date: Mon, 09 May 2022 17:13:14 +0000
Message-ID: <171976.c1121362243@nixpkgs.nixlore.dev>
In-Reply-To: <171976@nixpkgs.nixlore.dev>
References: <171976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171976#issuecomment-1121362243
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> discord does not seem to be planning to upgrade their electron. (check the submitted date on the [AUR package](https://aur.archlinux.org/packages/discord_arch_electron))

Discord 0.0.10 used Electron 7.1.11 while the current uses Electron 13, so Discord does update their version of Electron periodically. They just don't follow the Electron support guidelines to update in a timely fashion (13 is EOL), which is why I said it could take months.

I guess there is a fourth option, add format annotations for all package names. Then we have packages `noto-fonts-cjk-sans-vf`, `noto-fonts-cjk-sans-ttc`, `noto-fonts-cjk-serif-vf`, `noto-fonts-cjk-serif-ttc`. This neatly solves the defaulting problem because now there is no default. ☺️ There is kind of a default in that `noto-fonts-cjk` aliases to something, but I think it is clear that it should alias to `noto-fonts-cjk-sans-vf`, because that is what we want people to install.
