From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing KDE Plasma overrides user defined defaultFonts
Date: Fri, 28 Jan 2022 11:29:38 +0000
Message-ID: <157018.c1024126375@nixpkgs.nixlore.dev>
In-Reply-To: <157018@nixpkgs.nixlore.dev>
References: <157018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157018#issuecomment-1024126375
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I had also expected that KDE would use the fonts in fonts.fontconfig.defaultFonts to be honest.
> > 
> > 
> > KDE upstream would disagree with you, as FontConfig could be set to atrocious defaults in some random distributions. It would be up to NixOS maintainers to change the default.
> 
> Wouldn't a simple `mkDefault` fix the issue? In that case users are responsible for setting wrong or bad fonts themselves. And if none is set, the same behaviour as of today would be kept.

I am just clarifying the misconception that upstream should follow the Fontconfig default.
I find the current defaults satisfactory.
