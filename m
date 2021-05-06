From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kubernetes: extract module from nixpkgs into out-of-tree flake
Date: Thu, 06 May 2021 14:45:47 +0000
Message-ID: <115179.c833581818@nixpkgs.nixlore.dev>
In-Reply-To: <115179@nixpkgs.nixlore.dev>
References: <115179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115179#issuecomment-833581818
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am also a big fan of monorepo and if possible I would like to continue within nixpkgs, anyway having a host based on NixOS running would be perfect, IMHO it would be the best OS within a selfhosted / onpremise environment.

We are pursuing this with https://github.com/divnix/devos and `kubenix` support is in the pipeline.

I already [put the kubernetes packages in-tree on `kubenix`](https://github.com/blaggacao/kubenix/tree/master/pkgs/applications/networking/cluster), to have a better control over version bumps, but I guess I'll just copy over the kubernetes and k3s implementations, too.

So if people can agree on that they would not oppose to make the first step towards this issue on `kubenix`, then I'd be more than happy. I have no intent to lock in on any solution, and if the involved parties want to have a different place, I'd happily follow suit.

What do you guys think? Do we have a gentlemen agreement?
