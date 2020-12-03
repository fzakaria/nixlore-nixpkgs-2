From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox extensions discussion
Date: Thu, 03 Dec 2020 13:13:48 +0000
Message-ID: <105783.c737979940@nixpkgs.nixlore.dev>
In-Reply-To: <105783@nixpkgs.nixlore.dev>
References: <105783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105783#issuecomment-737979940
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The only "issue" is see with that, is that we move away from the Nixpkgs "menorepo" structure.
> > But I do agree, that it seems like the best solution to do it like that.
> > However, how would users use it? Because if they need to pin it in their configs or something, then it will quickly become outdated.
> > I think most users just want to run a `nix-channels --update`, and then do a rebuild. Having to recalculate a hash of a fetchFromGithub seems tedious for some.
> 
> There multiple ways: nix-channel, [niv](https://github.com/nmattia/niv) or nix flakes. Also see https://github.com/NixOS/nixos-hardware/#setup

For a moment I forget how channels works, sorry!



> I am not sure if an auto update mechanism is needed. Brower addons in itself very rarely a security issue more often then not updating them automatically is the issue (because addon owner sold the right to marketing firms etc.). I would keep this simple and just let the user update it

Do you then propose to keep them in nixpkgs? Or keep it away from nixpkgs in general, and let the user add them themselves?

EDIT: use the example that you gave in the PR
