From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: mark broken on Darwin
Date: Wed, 30 Sep 2020 19:59:26 +0000
Message-ID: <99195.c701612721@nixpkgs.nixlore.dev>
In-Reply-To: <99195@nixpkgs.nixlore.dev>
References: <99195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99195#issuecomment-701612721
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see conditional compilation in the project so I believe it does support macos https://github.com/GNOME/gspell/blob/ab47e23883c59f36b70859f33639095704caa4e7/gspell/gspell-osx.c#L53 and it is documented in the README.md for fractal https://gitlab.gnome.org/GNOME/fractal/-/blob/master/README.md#macos. So I think the issue is that both gspell and and fractal are not built with darwin support in mind.
