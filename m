From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts: 2020-01-23 -> unstable-2022-04-25 and other changes
Date: Mon, 20 Jun 2022 12:25:46 +0000
Message-ID: <170355.c1160384976@nixpkgs.nixlore.dev>
In-Reply-To: <170355@nixpkgs.nixlore.dev>
References: <170355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170355#issuecomment-1160384976
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ended up working most of this out, [Mathnerd314@1ca433a](https://github.com/Mathnerd314/nixpkgs/commit/1ca433ac84cf5dec3a06f19ad2f61fdb56ba5175).

Hey, thanks so much for doing this.  You clearly know about a billion times more about fonts than I do.

I've cherry-picked your commit into #178320 to avoid merge conflicts later; I hope that's okay.  If not, let me know, or open a standalone PR with that commit.

In either case, I will investigate the following, which I am also seeing with [Mathnerd314@1ca433a](https://github.com/Mathnerd314/nixpkgs/commit/1ca433ac84cf5dec3a06f19ad2f61fdb56ba5175):

> The resulting package even seems to work on my system (opening the default help / tutorial thing), yay! It still says:
>
> ```
> 06/02/22-12:04:57 ERROR failed to register crengine font: cannot register font <./fonts/noto/NotoSerif-BoldItalic.ttf>
> 06/02/22-12:04:57 ERROR failed to register crengine font: cannot register font <./fonts/noto/NotoSerif-Regular.ttf>
> ```
