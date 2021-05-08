From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 6.5 -> 6.6
Date: Sat, 08 May 2021 03:35:52 +0000
Message-ID: <119983.c835050225@nixpkgs.nixlore.dev>
In-Reply-To: <119983@nixpkgs.nixlore.dev>
References: <119983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119983#issuecomment-835050225
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding [ZHF](https://github.com/NixOS/nixpkgs/issues/122042), the [build failure](https://hydra.nixos.org/build/141571958/nixlog/4) with Glib 2.68 is not fixed in 6.6 AFAICT. https://github.com/Ardour/ardour/commit/cc7b8b1bc5fb19e0ec5e476741c55627d4b62ba9 is from March, while 6.6 was released in February.

https://discourse.ardour.org/t/last-call-for-ardour-6-7/105763/4 dated April 10 says 6.7 will be released "in 2-6 weeks", which works out to ending at the branch date.

If it's not released by then we'll have to backport the patch or use glib 2.66 or something.
