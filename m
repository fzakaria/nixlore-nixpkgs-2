From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Thu, 18 Jan 2024 01:12:16 +0000
Message-ID: <257733.c1897591165@nixpkgs.nixlore.dev>
In-Reply-To: <257733@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#issuecomment-1897591165
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the program `tachidesk-server` looks at `~/.local/Tachidesk` to write its setup. I let a comment not to forget what it's for
> 
> Whoah, okay. Cool
> 
> > I put the changes in the correct commits
> 
> It's still a bit of a mess though. If you inspect [f41a3de](https://github.com/NixOS/nixpkgs/commit/f41a3de4bdbeb5e2f0cd3fc3d4b60c815316c32d) and [`1b8aa9e`](https://github.com/NixOS/nixpkgs/pull/257733/commits/1b8aa9ed133a71fb3714a36c0efac368dec3dc10), you'll see that they have a bunch of non-test and non-release-note related changes. There's also a small weirdness with introducing `nixosTests` and removing it again in the first two commits, but it's not as critical.

Oh I'm sorry I'm not still really used to it  ^^', I try to fix this
