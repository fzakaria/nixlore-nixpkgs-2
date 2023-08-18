From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Woodpecker CI does not work correctly out of the box
Date: Fri, 18 Aug 2023 08:30:39 +0000
Message-ID: <249602.c1683558277@nixpkgs.nixlore.dev>
In-Reply-To: <249602@nixpkgs.nixlore.dev>
References: <249602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249602#issuecomment-1683558277
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The modules are kept lightweight and un-opinionated to avoid stepping on anybody's toes when they're trying to setup their own agents.

I don't think it would make sense to make them much more complicated, adding a `services.woodpecker-agents.*.path` option would be nice, but I'm not looking to make them more complicated than they currently are.

Instead, if you feel like the setup is still non-trivial, I'd recommend documenting how to setup the agents,  like it has been for e.g: the GitLab runners.
