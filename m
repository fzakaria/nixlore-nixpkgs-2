From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wineWowPackages do not build on darwin x86_64
Date: Wed, 15 Sep 2021 08:16:12 +0000
Message-ID: <137734.c919802017@nixpkgs.nixlore.dev>
In-Reply-To: <137734@nixpkgs.nixlore.dev>
References: <137734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137734#issuecomment-919802017
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WineWOW needs a multilib compiler, because it compiles both 32 and 64 bit code in a single build. If nix on darwin doesn't provide that, that would be the place to start.

Unfortunately, I don't have a mac and know little about how nix works on it.

Do wine32 and wine64 both work?
