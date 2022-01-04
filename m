From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Tue, 04 Jan 2022 19:54:14 +0000
Message-ID: <151902.c1005124705@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1005124705
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Synthetica9 thanks for [0860d0d](https://github.com/NixOS/nixpkgs/commit/0860d0db4f74770677011bf9c95a1d76b38ba512) but can you please drop [5ec0950](https://github.com/NixOS/nixpkgs/commit/5ec09505462c098e8189b611932a8a3795c978a8)? 

✅

> One possibility would be to add sway_1_6 and sway_1_7 and start with sway = sway_1_6 if necessary.

Might honestly be the best option in this case, re-evaluate once all or most electron packages have the relevant patch.

>  However, the NixOS module **intentionally doesn't offer a package option** so this is still not that convenient (requiring e.g. an overlay). 
> 
> (emphasis mine)

What's the reasoning behind this? 

> I don't think there's any interest in a workaround (understandably).

Yeah, I fully understand the sentiment of the wlroots people to not want to do such a workaround, but but it leaves us in a difficult situation downstream.
