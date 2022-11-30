From: "betalars" <betalars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Wed, 30 Nov 2022 12:36:51 +0000
Message-ID: <201951.c1332080959@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1332080959
X-GitHub-Login: betalars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the font detection thing sounds a bit suspicious as the idea of NixOS is to have declarative configuration and magically detecting fonts goes against that. At best you could do a switch for plasma, which defaults to some logic based on `i18n.defaultLocale` / `i18n.supportedLocales`, and use that to decide if -uncommon should be installed. I think doing per-locale packages would be overkill.

I don't like the idea, that users need to install the uncommon font package to be able to automatically use the fonts, that are most common for them, when we can make a mostly good enough guess based on a users locale.

Programs are choosing reasonable presets based on a users Locale all the time. Including on NixOS. I really do not see, why we would not consider a users locale in determining, what fonts are common to them.
