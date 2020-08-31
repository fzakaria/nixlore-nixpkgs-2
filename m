From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications over-scaled on HiDPI display
Date: Mon, 31 Aug 2020 15:23:32 +0000
Message-ID: <96055.c683848093@nixpkgs.nixlore.dev>
In-Reply-To: <96055@nixpkgs.nixlore.dev>
References: <96055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96055#issuecomment-683848093
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel

Played with `System Setting - Hardware - Display and Monitor - Global scale`.
It's even more confusing. I expect the scale to be slightly bigger than `1.4x` but it seems to jump to `2.0x` when set to `1.5x` or larger, or `1.0x` (default).

![Screenshot_20200831_231347](https://user-images.githubusercontent.com/14816024/91735981-a2377800-ebdf-11ea-821e-5814ea9c3379.png)

Well, I don't know the detail about how global settings work. I can't discover `QT_SCREEN_SCALE_FACTORS` from `env`, but it is somehow passed to the apps.

> It (QT_AUTO_SCREEN_SCALE_FACTOR) is off by default on my desktop, and I still see overscaling. :thinking:

Do you check it by `env`? Not sure if there's any other hidden configuration.
