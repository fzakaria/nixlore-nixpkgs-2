From: "sdedovic" <sdedovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option `qt5.platformTheme = "kde"` breaks several packages
Date: Mon, 22 Jul 2024 21:28:15 +0000
Message-ID: <206444.c2243845374@nixpkgs.nixlore.dev>
In-Reply-To: <206444@nixpkgs.nixlore.dev>
References: <206444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206444#issuecomment-2243845374
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current workaround, in my home-manager setup, is to set `qt.platformTheme = null;` (the default) .

This does cause some guis to look really ugly and have the wrong colors. Why this works, I haven't fully investigated. But the module definition is here:
https://github.com/nix-community/home-manager/blob/master/modules/misc/qt.nix
