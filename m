From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Sun, 07 Sep 2025 19:44:09 +0000
Message-ID: <259641.c3263998655@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-3263998655
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I also plan to upstream the core modules to `home-manager`. However, the high-level, type-safe modules for specific applications (like `cosmic-files`) or COSMIC components (like `appearance`) will remain in `cosmic-manager`. Because it is probably out-of-scope for home-manager.
> 
> Have you thought about upstreaming some of those options to the NixOS Cosmic module?

I am already doing so in #440803, but probably just that. After this PR is merged, I will probably add a NixOS module in cosmic-manager for the specific modules
