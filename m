From: "planetbeldar" <planetbeldar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnetCorePackages.*_6_0: 6.0.0 -> 6.0.3
Date: Wed, 16 Mar 2022 09:52:21 +0000
Message-ID: <164276.c1068933746@nixpkgs.nixlore.dev>
In-Reply-To: <164276@nixpkgs.nixlore.dev>
References: <164276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164276#issuecomment-1068933746
X-GitHub-Login: planetbeldar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3 packages failed to build:
> * ArchiSteamFarm
> * github-runner
> * ryujinx

I guess these failing packages didn't get picked up by nixpkgs-review because they're not compatible with my darwin machine?
Is there any way to know of packages that wont get built with nixpkgs-review but depend on the changes you've made?

I'll install nix on my linux machine and see what I can do about it.
