From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Tue, 11 Jul 2023 09:32:02 +0000
Message-ID: <242026.c1630482250@nixpkgs.nixlore.dev>
In-Reply-To: <242026@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#issuecomment-1630482250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering what?

That you first need to dust it off and immediately several outdated things where found which where no longer true. 

> The main point of this PR is the alternative api layout, which would be more effort to change.

I think it should be rather easy to change the other PR to attrsOf submodules.

> And my ulterior motive here is obviously to keep the nixos module looking close to the rest of the external module to save time when porting the rest of the it in the future.

Sure but that is nothing which should influence the decision we take.

---


I think the other PR is having a more cleaned up implementation which is easier to understand and we should take that one.
