From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: add aarch64-darwin as a supportedSystem
Date: Mon, 31 May 2021 12:31:25 +0000
Message-ID: <124887.c851458984@nixpkgs.nixlore.dev>
In-Reply-To: <124887@nixpkgs.nixlore.dev>
References: <124887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124887#issuecomment-851458984
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc My intent was only to move forward to see how far we can get to support aarch64-darwin, as everything is ready except that hydra is not building the packages. There was absolutely no intention to do harm. 

I've asked a question on the original PR to clarify how we can move to ofborg 10 days ago and received no answer. I've also linked this thread and gave it two days to simmer. This is according to our current contributor guidelines, but correct me if I've missed something.

I wasn't aware that ofborg needs changes to evaluate another platform and have misunderstood that concern. I do not understand yet what's missing or if we can fix that somehow outside of ofborg to move this forward?

For Tier 3 support ofborg isn't required and the requirement is for hydra not to block the channel (this is somewhat hard to achieve given how tarball job works, but we can fix that). Should we aim for that to start with?
