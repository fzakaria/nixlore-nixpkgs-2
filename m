From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 22 Dec 2023 08:39:19 +0000
Message-ID: <251687.c1867395957@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-1867395957
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You may want to have a look to see what else you'd like to backport: [michaelshmitty/cryptpad-flake@main/module.nix](https://github.com/michaelshmitty/cryptpad-flake/blob/main/module.nix?rgh-link-date=2023-12-21T20%3A50%3A16Z)
> 
> Ugh, indentation is different so it's not easy to compare and pick either... Did you use a tool for formatting? iirc there's still no agreement on nix formatting rule so stuff like nixfmt / nixpkgs-fmt aren't standard, but I guess I ought to give them a try..
> 
That's annoying, sorry for that. Yes I use nixpkgs-fmt for all my nix expressions. Even though there's no standard, I like to have some consistency for my own files. My suggestion to have a look at the flake was intended for @drupol because he's been so eagerly helping out. So don't feel obliged. It's great you got this ball rolling to get Cryptpad back into nixpkgs, thanks!

> For the rest I'll check if the patch is still needed & cleanup a bit over the weekend, you've both been working too fast for me. Thanks for picking up the slack :)

No worries, I have the time. I just didn't know how to iterate quickly and add commits to this PR, but @drupol is already doing it. Supposedly there is away for you to allow contributions to this PR by others, but you have to enable it or something. I don't know about that. Luckily the ability to compose stuff in Nix helps out here.
