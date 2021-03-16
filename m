From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-horizon-client crashes upon attempting to connect
Date: Tue, 16 Mar 2021 23:58:18 +0000
Message-ID: <109312.c800691098@nixpkgs.nixlore.dev>
In-Reply-To: <109312@nixpkgs.nixlore.dev>
References: <109312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109312#issuecomment-800691098
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've recreated the crash on my machine as well. I also go through two login prompts to sign in, and if i click away from the login prompt on the second screen, it crashes. Clicking away on the first screen is fine. I guess I've never clicked away on the second prompt before. I'll look into this.

I'm willing to bet that display scale issue is because vmware thinks you're running with high DPI. if `xdpyinfo | grep dots` says you're not at 96x96 that could be the cause. That probably belongs in a separate github issue though.
