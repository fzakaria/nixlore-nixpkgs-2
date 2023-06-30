From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.thorlabspm100: init at 1.2.2
Date: Fri, 30 Jun 2023 05:42:31 +0000
Message-ID: <240501.c1614157346@nixpkgs.nixlore.dev>
In-Reply-To: <240501@nixpkgs.nixlore.dev>
References: <240501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240501#issuecomment-1614157346
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The hash before seems to be the head of the master branch. Since we need v1.2.2 here, we add `--rev v1.2.2` as an argument to `nix-prefetch-git`.
> 
> It is easy to get the hash by leaving `hash = ""` and building the package with `nix-build -A python310Packages.thorlabspm100`, which will give you an error like the one above.

Thanks for clarifying. Is there anything else you want me to change?
