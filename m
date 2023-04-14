From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Fri, 14 Apr 2023 12:05:35 +0000
Message-ID: <225191.c1508403584@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1508403584
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ethindp
> 
> > My fix for this significantly reduced the convoluted mess of that process, though I now see that it broke things.
> 
> I'm sorry, getting hands on NixOS here myself. What happened, what broke and why gnat6 got dropped is a mystery to me still today from what I understand of NixOS.

FWIW, we have a policy of cleaning up old compilers (https://github.com/NixOS/nixpkgs/projects/18), gnat6 was dropped in 283b4c25f416ecf75d53afa108e9753e57ba3d66 / #210564 with gnat9, gnat10.

The rationale was the following:

> They haven't succeeded for half a year and people don't seem
> to miss them, so let's reduce the clutter on Hydra, etc.
> https://hydra.nixos.org/job/nixpkgs/trunk/gnat10.x86_64-linux/all

So it's a maintenance thing.
