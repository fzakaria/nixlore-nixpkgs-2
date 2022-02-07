From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linthesia: init at 0.8.0
Date: Mon, 07 Feb 2022 19:34:58 +0000
Message-ID: <157455.c1031842885@nixpkgs.nixlore.dev>
In-Reply-To: <157455@nixpkgs.nixlore.dev>
References: <157455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157455#issuecomment-1031842885
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(@McSinyx)
> Have you contacted upstream about compatibility with SDL_ttf 2.0.18? 

Nope.

> Unless it is NixOS-specific problem with its integration, I don't think rushing inclusion of linthesia with SDL_ttf 2.0.15 is the right thing to do here and linthesia should be fixed instead.

It's not *perfect* but it is functional and pretty easily removed once upstream figures their stuff out. I'm not in the mood to start recursing into this problem much since I'm like halfway-burnt-out and we do this kind of thing in nixpkgs a lot [already](https://i.ckie.dev/62pAUxa.txt). 

Waiting until code is perfect is not a viable approach for large projects like this where PRs that are open for a while inevitably start getting conflicts, missing out on treewide changes, etc. Dependencies *do* make major changes in minor bumps and we just have to deal with that as downstream consumers.
