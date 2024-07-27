From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Hinted version of `noto-fonts`
Date: Sat, 27 Jul 2024 17:15:37 +0000
Message-ID: <247018.c2254204003@nixpkgs.nixlore.dev>
In-Reply-To: <247018@nixpkgs.nixlore.dev>
References: <247018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247018#issuecomment-2254204003
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently working on a refactor of noto-font, so i can probably accommodate a hinted version in that refactor.

> I guess if we aren't shipping the fontconfig properly then that's an issue to address.

We are not shipping any fontconfig's with noto-fonts, and our default fontconfig has autohinting disabled but can be enabled with `fonts.fontconfig.hinting.autohint`
