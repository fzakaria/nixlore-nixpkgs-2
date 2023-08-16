From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixVersions.stable: 2.15 -> 2.17
Date: Wed, 16 Aug 2023 15:41:10 +0000
Message-ID: <247475.c1680849956@nixpkgs.nixlore.dev>
In-Reply-To: <247475@nixpkgs.nixlore.dev>
References: <247475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247475#issuecomment-1680849956
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I asked two questions, I don't think that you have answered either of them in a way that I can understand or consider to be actionable for future PRs.

That's because this is something to figure out, I am on vacations right now and I cannot say things that I didn't determine yet, if that does not help you for future PRs, please consider not upgrading `nixVersions.stable` please.

> 
> > How long are we supposed to wait?

If you want a number, I'd say, 1 month in general is a good amount of time for critical packages, for vacations periods like summer (and especially during large scale Chaos events such as C3Camp for example).

I would advise to wait 3 months after a Nix release.

> > Was I expected to fix it myself to unblock this PR?

No. As I explained in my previous message:

> I'm not sure you are expected to fix it **because you cannot know all the bugs as Nix release management itself did not prove itself to be very stable and that's fine: software have bugs**. But this is my responsibility and the responsibility of every Nixpkgs contributor/maintainer who care about this working for everyone, especially for complicated things like the Nix package manager, which is the core of NixOS, to ensure that we don't actively go out there and break things if we are aware they may not work. So please understand my side on this.

Fixing it yourself or fixing it wouldn't have unblocked this PR anyway.
