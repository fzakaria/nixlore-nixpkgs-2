From: "pwetzel" <pwetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 19.3.3 -> 19.3.5
Date: Thu, 18 Jun 2020 00:55:45 +0000
Message-ID: <90559.c645704507@nixpkgs.nixlore.dev>
In-Reply-To: <90559@nixpkgs.nixlore.dev>
References: <90559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90559#issuecomment-645704507
X-GitHub-Login: pwetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your reply, and sorry for the slow turn around. I got wrapped around the axle on something like #85866 while trying to find test assets. 

> Running with the 19.3.5 driver on various GPU seems much more worthwhile

This makes sense to me. I'm running this now on: 
 - amdgpu on Vega 8
 - modesetting on Ivybridge, Skylake

How many/what kinds of GPUs would give you confidence for merging? Are there any particular tests you would suggest?

> (even if running SW were compiled against 19.3.3).

Is there a way to do that? I guess you could manually edit the nix store; I've never tried that. It's taking me over a day to build a desktop with this, if there's a better way I'm all ears.
 
> There's actually precedent that in the past such patch bump in mesa caused too many problems on a nixos stable release and it had to be reverted.

I seem to be the only person with a problem on 19.3.3. If you think this is too risky for the payoff, I would respect that.
