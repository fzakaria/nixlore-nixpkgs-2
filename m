From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fusion 360 through wine
Date: Mon, 11 Nov 2024 01:56:15 +0000
Message-ID: <171182.c2467081726@nixpkgs.nixlore.dev>
In-Reply-To: <171182@nixpkgs.nixlore.dev>
References: <171182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171182#issuecomment-2467081726
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gotten pretty good at porting Windows software to Nix, but now my partner has switched to Plasticity. :P Barring a bounty on it, I'm probably not gonna be able to take a crack at it for awhile.

If anyone's interested in implementing this themselves, I'd say, take a look at my [port of VRoid Studio to Nix](https://github.com/crabdancing/vroid-studio-nix). It cobbles together [emmanuelrosa's](https://github.com/emmanuelrosa) mkwindowsapp, and [nix-gaming's](https://github.com/fufexan/nix-gaming) Proton GE in a kinda gross hacky non-license-violating package. Will say, obviously the hackiness of this makes it not great for being upstreamed to nixpkgs proper, but it can at least get the job done and maybe pave the way to a better solution.

I've found that since a lot of the Proton patches to Wine were made by Steam to port 3D _games_, it actually can work pretty well too with 3D modeling / development tools.
