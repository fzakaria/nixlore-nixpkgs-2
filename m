From: "aaronpkelly" <aaronpkelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs builds different on my system, compared to inside a docker container
Date: Sun, 23 Apr 2023 21:08:11 +0000
Message-ID: <227804.c1519168951@nixpkgs.nixlore.dev>
In-Reply-To: <227804@nixpkgs.nixlore.dev>
References: <227804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227804#issuecomment-1519168951
X-GitHub-Login: aaronpkelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fully agree with everything you say @turboMaCk , but I can't locate what that different input is, which causes my derivation to be different. I'll continue to search

I've attempted to examine how the nodejs derivations are built using the command `nix show-derivation -r <DERIVISION.drv>`... but when I compare my derivation, and the one inside a `nixos/nix` docker container, there is no difference apart from the final `nodejs` derivation

In-case someone can spot something I can't, here are the derivations I compared:
- [nodejs-18.15.0.drv nixos/nix docker image derivation (correct)](https://gist.github.com/aaronpkelly/0cca300e8738a61b48556b163b34dea1)
- [nodejs-18.15.0.drv my current system derivation (incorrect)](https://gist.github.com/aaronpkelly/c4eb7141ead581e3aa746616a90683f0)
