From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.09 Feature freeze items
Date: Mon, 17 Aug 2020 08:35:57 +0000
Message-ID: <95475.c674743478@nixpkgs.nixlore.dev>
In-Reply-To: <95475@nixpkgs.nixlore.dev>
References: <95475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95475#issuecomment-674743478
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace do you know how big the GNOME breakage would be?

The amount of breakage when updating gnome can vary, but in general updating desktop environments etc. in nixos is very difficult because we don't really have an automatic testing to verify.  Here's an excellent example of this issue https://github.com/NixOS/nixpkgs/issues/84634#issuecomment-674729990. There are bugs we haven't noticed for a while because it's a thing I don't use.
So I'm actually thankful we'll have 3.36 on stable, which is something that has been checked up on for a while now. 

> If it's not too bad I don't see why we couldn't just backport it after release.

That is a major upgrade, and generally, in a stable distribution, it is something that couldn't be backported.
After 20.09 is released it's totally "feature frozen". So that would be a bunch of UI/UX changes breaking the freeze.

> Why don't we release NixOS one month later? This will sync up with Ubuntu too.

As for ever pushing our release a month forward to accommodate gnome's release (which happens in the *.03 in *.09 exactly btw), this still wouldn't be enough time because we lack the resources. I would agree with most things @jonringer mentioned https://github.com/NixOS/nixpkgs/issues/95475#issuecomment-674690777, but I do understand for a general user pov accommodating to have the latest just makes sense. I think changing the actual dates in which we "consistently try to aim for" should be done with a lot of reasoning.  Though let's be real: NixOS 20.03 was a NixOS 20.04. But pushing the date to the month we actually are releasing on isn't going to make us more punctual either :rofl: .
Anyways, I think this a discussion better had at https://github.com/NixOS/nixpkgs/issues/95535. 
My principle for changing things up is we should do smaller but still impacting and meaningful changes. See https://github.com/NixOS/nixpkgs/issues/95535 (Changes from last year). We have to remember that someone new is going to have to duplicate this process in six months and still produce a consistent experience.
