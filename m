From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixVersions.stable: 2.15 -> 2.17
Date: Wed, 16 Aug 2023 15:01:29 +0000
Message-ID: <247475.c1680783481@nixpkgs.nixlore.dev>
In-Reply-To: <247475@nixpkgs.nixlore.dev>
References: <247475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247475#issuecomment-1680783481
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > so we should await a fix on their side IMHO.
> > > 
> > > 
> > > Merging this PR may motivate people to submit a fix.
> > 
> > 
> > Let's not do that anymore, please. Stable versions of Nix even on unstable are important, otherwise, this creates more work for release managers to triage what's going on, especially with respect to support channels.
> 
> At the time I made the comment there hadn't been any activity on the linked issue for almost a week. How long are we supposed to wait?

I understand, but, like, people are on vacations (preparing for vacations, etc.), etc. Saying that it will motivate them to submit a fix is a bit rude to people in those contexts.

For packages as critical as Nix (see the last upgrade for reference), it is preferable to collect much more working samples and run **extensive** testing, for the `nixVersions.stable`, at least, as a RM, this is my policy and you are free to ignore it but then this may make my work harder if there are things I have to deal with, like Nix bugs, asking Nix core team for backports for released versions, etc. Case in point: #224830.

I am planning to write a proper policy on the subject and submit to the community. BTW, this is not specific to `nixVersions.stable`, there is a subset of packages which are critical to NixOS, e.g. bootloaders or systemd.

> Was I expected to fix it myself to unblock this PR?

I'm not sure you are expected to fix it because you cannot know all the bugs as Nix release management itself did not prove itself to be very stable and that's fine: software have bugs. But this is my responsibility and the responsibility of every Nixpkgs contributor/maintainer who care about this working for everyone, especially for complicated things like the Nix package manager, which is the core of NixOS, to ensure that we don't actively go out there and break things if we are aware they may not work. So please understand my side on this.
