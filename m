From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark packages that never built ok broken
Date: Sun, 11 Dec 2022 22:59:34 +0000
Message-ID: <203997.c1345680908@nixpkgs.nixlore.dev>
In-Reply-To: <203997@nixpkgs.nixlore.dev>
References: <203997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203997#issuecomment-1345680908
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is ready to go, let me know if there's anything else you'd like to see here. I'll look further into why the missing of the `stdenv` variable as input was not caught by my scripts, I am still not very sure about that. Used nix-eval-jobs to find the remaining issues after struggling with finding them for a bit.
