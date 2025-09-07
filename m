From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Sun, 07 Sep 2025 12:38:09 +0000
Message-ID: <259641.c3263746026@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-3263746026
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I'm pretty sure you can remove certain apps already, some are needed for the desktop to work through.
> > 
> > 
> > So I just checked and indeed there is a `environment.cosmic.excludePackages` option, but only for Unstable NixOS. Which is fine, since I can wait until 25.11 becomes stable. I guess I was more leaning more towards configuring system settings and application settings, but I guess some of that could be more in the realm of Home Manager options.
> 
> I suspect cosmic-manager will be more usable once COSMIC has it's first stable release and [@HeitorAugustoLN](https://github.com/HeitorAugustoLN) has more time with it as he is part of the COSMIC team handling the packaging and updates.

`cosmic-manager` is fully usable, though it still needs some documentation. I'm currently upstreaming some of its components to `nixpkgs` (#440544) to enable system-wide COSMIC configurations (#440803).

I also plan to upstream the core modules to `home-manager`. However, the high-level, type-safe modules for specific applications (like `cosmic-files`) or COSMIC components (like `appearance`) will remain in `cosmic-manager`. Because it is probably out-of-scope for home-manager.
