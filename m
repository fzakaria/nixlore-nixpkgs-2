From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MultiMC package violates trademark requirements
Date: Thu, 29 Jul 2021 23:52:28 +0000
Message-ID: <131983.c889531419@nixpkgs.nixlore.dev>
In-Reply-To: <131983@nixpkgs.nixlore.dev>
References: <131983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131983#issuecomment-889531419
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leo60228 @legendofmiracles packaging Minecraft directly with Nix is outside the scope of this discussion.

@Forkk 
> You cannot pin Minecraft, or Forge, or Fabric, and so you cannot prevent them from changing and breaking this software you have pinned at a specific version. By doing so, you are only making it less reliable, which is counter to one of Nix's core goals.

I think this is acceptable. If it were possible to (with ease) completely declaratively describe a Minecraft installation, we wouldn't even need MultiMC in the first place!

> I think the ideal solution for most users who just want a package that always works is to do what I did on NixOS and just run the official binary releases in an FHS-compatible chroot, so they can be auto updated as normal.

As you say, this is entirely possible and users who would like to bypass the purity and immutability provided by Nix package installations are welcome to do so, keeping this package in its current form in nixpkgs isn't stopping anyone from doing it. 

The barrier to entry for NixOS and Nix in general is pretty high and I expect anyone using nixpkgs to understand the implications of pinned software versions. There will never be an auto-updater for MultiMC here. I don't agree that MultiMC is being made less reliable by being slightly out of date. Sure, future versions of Minecraft aren't guaranteed to work until the software is updated but _previous_ versions of the game will always keep running which I think is a more important point on the reliability front. This package has maintainers (like me) who play Minecraft regularly and will update the package swiftly if something stops working. There isn't even anything stopping you from submitting a PR to update MultiMC if you notice that something's wrong and that no one else has done it.

> Work is already underway to make this easier, so if this is the way you'd like to proceed, hopefully it will be made easy soon.

Honestly, I'd love to not even have to mess with branding at all, but I am willing to work with you to re-brand (when it is feasible) since it is apparent that the risk of getting support requests originating from this package is too high for the project. I also think that using the Apache 2.0 license to gate-keep the distribution of binaries is uncalled for since you're still calling for a re-brand even if we stop distributing our own MultiMC binaries.
