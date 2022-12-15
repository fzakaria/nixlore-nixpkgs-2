From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark packages that never built ok broken
Date: Thu, 15 Dec 2022 07:46:22 +0000
Message-ID: <203997.c1352674741@nixpkgs.nixlore.dev>
In-Reply-To: <203997@nixpkgs.nixlore.dev>
References: <203997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203997#issuecomment-1352674741
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh interesting, I think the subunit python package inherits some properties from the other derivation, including meta. This causes the broken mark to propagate to the package too...

pkgs/development/python-modules/subunit/default.nix

I'll revert the subunit broken mark later, it can be solved in another way in the future.
