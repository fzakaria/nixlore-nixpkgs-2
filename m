From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "noto-fonts-cjk: switch back to variable font"
Date: Fri, 03 Mar 2023 13:08:47 +0000
Message-ID: <205641.c1453509877@nixpkgs.nixlore.dev>
In-Reply-To: <205641@nixpkgs.nixlore.dev>
References: <205641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205641#issuecomment-1453509877
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe it is showing JP-style glyphs instead of Chinese style

I can read and distinguish between Japanese and Chinese characters. That's unrelated. I'm talking about font weights.

> But if it's really random and VF vs no VF has no effect 

No. Maybe my wording is somehow confusing. But to be simple,
1. I don't have any explicit "weight" setting in my (font)config.
2. noto-fonts-cjk non-VF fonts work fine always.
3. noto-fonts-cjk VF fonts default to `Regular` weight for some nixpkgs revision, to `Light`/`Bold` weight for some other ones, despite no font-specific configs or packages changed except the KDE/Qt itself.
4. I guess the issue is about "what's the default weight chosen". Or maybe it only recognized `Light` variant preset sometimes.

There are definitely some bugs in Qt, but I don't know how to reliably test/reproduce it.
