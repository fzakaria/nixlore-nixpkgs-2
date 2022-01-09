From: "tholzschuh" <tholzschuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Sun, 09 Jan 2022 09:41:18 +0000
Message-ID: <148479.c1008263661@nixpkgs.nixlore.dev>
In-Reply-To: <148479@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#issuecomment-1008263661
X-GitHub-Login: tholzschuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right now I think the problem is that VCV Rack doesn't actually let you download the Rack Pro binary until you've bought it. (This is unlike other "freemium" software, for example the Bitwig DAW, where there's just one binary but at runtime it checks whether you've bought a license and opens either as the demo version or a paid version accordingly.) And I don't personally have Pro because Standalone Rack is sufficient for me, and money has been a little tight (though I have bought a commercial VCV plugin before and have my eye on others) so I can't test anything with the VCV Rack Pro binary. 

I bought the Pro version and would of course help where possible.
I'm not really experienced at all in packaging with nix (so far).

The Pro-version comes with a text file with installation instructions:
There's a Rack Pro folder that one should copy to some places, and two VST2 libraries that one should copy to some VST-locations.

> We should maybe reach out to the VST devs about how to enable Rack Pro on Nix / NixOS, and explain to them why that will require a patched binary, but it might help to have Nix users who have bought or would buy Rack Pro so we can demonstrate why they should support Nix compatibility.

As I said above: I'm a NixOS user that bought Rack Pro.
Maybe some others have too?
 
> The other wrinkle here is that the two distinguishing features of Pro are 1) professional support and 2) VCV Rack as a VST plugin for digital audio workstations (DAWs). So it only really makes sense to package VCV Rack Pro for Nix if we make sure the VST version works; I think someone who has more experience with VSTs should look at it.
> 
> Anyway, since it looks like Pro would have to be a separate package anyway, I think this update to the existing derivation should proceed, but maybe with a note that it's specifically for the free version of VCV Rack and not for Pro.

Yeah, I was just asking out of curiosity about the Pro-package.

The derivation suggested in this PR works perfectly well, so I'd definitely like to see it being accepted.
