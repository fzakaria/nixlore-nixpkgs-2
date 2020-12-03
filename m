From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extensions discussion
Date: Thu, 03 Dec 2020 12:30:13 +0000
Message-ID: <105783.c737920744@nixpkgs.nixlore.dev>
In-Reply-To: <105783@nixpkgs.nixlore.dev>
References: <105783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105783#issuecomment-737920744
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only "issue" is see with that, is that we move away from the Nixpkgs "menorepo" structure.
> But I do agree, that it seems like the best solution to do it like that.
> 
> However, how would users use it? Because if they need to pin it in their configs or something, then it will quickly become outdated.
> I think most users just want to run a `nix-channels --update`, and then do a rebuild. Having to recalculate a hash of a fetchFromGithub seems tedious for some.

There multiple ways: nix-channel, [niv](https://github.com/nmattia/niv) or nix flakes. Also see https://github.com/NixOS/nixos-hardware/#setup
