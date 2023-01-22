From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts: 20201206-phase3 -> 23.4.1
Date: Sun, 22 Jan 2023 00:08:01 +0000
Message-ID: <211672.c1399361914@nixpkgs.nixlore.dev>
In-Reply-To: <211672@nixpkgs.nixlore.dev>
References: <211672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211672#issuecomment-1399361914
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * Arimo, Cousine, Tinos (Not sure if these ones even should be in noto-fonts)

Right, in the other PR I split those out into a package croscore-fonts. Google actually has separate source repos for them under https://github.com/googlefonts/

>     * Noto Sans Display (The source files for this were never in the latin-greek-cyrillic repo and the Serif Display files got removed from that repo, so not sure if we are ever going to see a new version of this font)

This is another weird one, the source files got merged with the main Noto Sans fonts. So you get the Display style of the Noto Sans font, rather than a separate Noto Sans Display font. I opened https://github.com/notofonts/notobuilder/issues/17 but they haven't done anything yet.
