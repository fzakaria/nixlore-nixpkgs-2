From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: kubernetes: 1.19.5 -> 1.20.1
Date: Fri, 19 Feb 2021 09:48:17 +0000
Message-ID: <109275.c781963494@nixpkgs.nixlore.dev>
In-Reply-To: <109275@nixpkgs.nixlore.dev>
References: <109275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109275#issuecomment-781963494
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ymatsiuk I finally got the time to look at this, sorry it took so long.

I believe these two commits fixes the coredns deployment issues: 

https://github.com/johanot/nixpkgs/commit/e839f26e7536ce02829d55f1d731aa2bcedde87c
(ref: https://github.com/coredns/coredns/pull/3737)

and

https://github.com/johanot/nixpkgs/commit/4a821aa1063d9e84e23cecf1dabd334094bfed59
(ref: https://github.com/kubernetes/kubernetes/issues/99232)

You are welcome to cherry-pick these onto your branch.

Can you please also bump this to kubernetes v1.20.4 (in a separate commit) and maybe rebase with nixos-unstable?

Hopefully we can then get this show on the road :)
