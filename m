From: "xave" <xave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnglab: init at 0.5.0
Date: Mon, 03 Oct 2022 17:42:51 +0000
Message-ID: <194082.c1265809721@nixpkgs.nixlore.dev>
In-Reply-To: <194082@nixpkgs.nixlore.dev>
References: <194082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194082#issuecomment-1265809721
X-GitHub-Login: xave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Certainly. I'm on aarch64-darwin. What's the best command to run? The one above tells me "Has to be executed from nixpkgs repository".
> 
> This should do the trick: `nix run github:dit7ya/nixpkgs/dnglab#dnglab`

I have a pretty stock nix setup, and don't have the experimental features set. 

```error: experimental Nix feature 'nix-command' is disabled; use '--extra-experimental-features nix-command' to override```. 

Note sure what the best way to do this is. The following led to it also asking me to do something with nix flakes.

`nix --extra-experimental-features nix-command run github:dit7ya/nixpkgs/dnglab#dnglab`
