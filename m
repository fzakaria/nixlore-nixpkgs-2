From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-cjk: add missing serif font
Date: Wed, 15 Dec 2021 20:14:56 +0000
Message-ID: <145767.c995179668@nixpkgs.nixlore.dev>
In-Reply-To: <145767@nixpkgs.nixlore.dev>
References: <145767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145767#issuecomment-995179668
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We'd have noto-sans-cjk, noto-serif-cjk, and then noto-fonts-cjk would be an alias to noto-sans-cjk.

I pushed a change to do this and also added a release note entry.

>  Does the variable font contain the settings for those weights so that Demilight etc. show up as choices in the font menu?

It does. With variable fonts, you can *choose* to use custom weights if the software supports it but the presets are still there.

![Screen Shot 2021-12-16 at 4 08 03 AM](https://user-images.githubusercontent.com/7343721/146256312-064371bf-3a36-41f3-b4ba-4135a41a7472.png)

> Also googlefonts/noto-fonts#2084 suggests the variable fonts are not hinted.

A cursory web search suggests that hinting is different for TTF and OTF fonts. I'm guessing googlefonts/noto-fonts#2084 doesn't apply to Noto CJK, which only has OTF fonts. This would explain why noto-fonts has hinted and unhinted versions while noto-cjk does not.
