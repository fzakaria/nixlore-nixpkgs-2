From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Thu, 18 May 2023 14:30:13 +0000
Message-ID: <216003.c1553152994@nixpkgs.nixlore.dev>
In-Reply-To: <216003@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#issuecomment-1553152994
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, one of the maintainers of Input Leap here.

This PR looks like it does the job of what I was trying to accomplish with @KoviRobi on [this branch](https://github.com/shymega/nixpkgs/tree/add/input-leap).

I have some feedback on this PR, which I'll review shortly. I have also raised this with @KoviRobi, who I think is going to look at this PR soon as well.

With regards to Input Leap's next 'stable release', I can't say when that'll happen. There's quite a backlog, and we're also waiting for a PR to be rebased that adds Qt 6 support. Maybe we should come back to this PR when Qt 6 is merged? We'll be doing compiler flags for Qt 5/6 so that distros aren't left behind.

Additionally, we recently merged `libei` support, and having support for that in the Nix package would be great - I see #232421 has already been opened.
