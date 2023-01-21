From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts: 20201206-phase3 -> 23.4.1
Date: Sat, 21 Jan 2023 15:28:02 +0000
Message-ID: <211672.c1399271467@nixpkgs.nixlore.dev>
In-Reply-To: <211672@nixpkgs.nixlore.dev>
References: <211672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211672#issuecomment-1399271467
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Particularly since some fonts are missing,

From looking at the repos, there are indeed a few fonts that are missing that were in the old repo:
- Arimo, Cousine, Tinos (Not sure if these ones even should be in noto-fonts)
- Noto Sans Display (The source files for this were never in the latin-greek-cyrillic repo and the Serif Display files got removed from that repo, so not sure if we are ever going to see a new version of this font)
- Noto Kufi Arabic (This one is diffidently missing)

> If a package is not a release but a commit from a repository, [...] the date must be in unstable-YYYY-MM-DD format."

Missed that, also missed typed the year gone, fix that with a rebase.

> I already made a PR to update the fonts, https://github.com/NixOS/nixpkgs/pull/170355, but it got stalled due to koreader. I think there are also some other questions like whether switching to variable fonts is a good idea, but I think those are best answered by committing it and seeing how many people complain. Up to you if you want to reuse my Python script for processing fonts, the approach here is a bit simpler.

Gone look into that and see what's needed to change over to variable fonts, but probably need to mark koreader as broken for now if we change to variable fonts.
