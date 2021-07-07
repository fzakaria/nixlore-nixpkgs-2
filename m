From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/vault: init
Date: Wed, 07 Jul 2021 15:16:33 +0000
Message-ID: <129426.c875692493@nixpkgs.nixlore.dev>
In-Reply-To: <129426@nixpkgs.nixlore.dev>
References: <129426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129426#issuecomment-875692493
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc vault maintainers @rushmorem @LnL7 @offlinehacker @pradeepchhetri @Chili-Man
> 
> Nitpick: this adds `services.vault-agent` whereas the commit and PR call it `vault`. Maybe change that to `vault-agent`?

Good point with the naming, I should probably split up the commits anyway - one to add the agent, the other to add the keys module.
