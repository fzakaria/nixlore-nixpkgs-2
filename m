From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Package bumps should reference release notes
Date: Mon, 14 Nov 2022 16:24:13 +0000
Message-ID: <200922.c1314025157@nixpkgs.nixlore.dev>
In-Reply-To: <200922@nixpkgs.nixlore.dev>
References: <200922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200922#issuecomment-1314025157
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Having someone review the release notes on package bumps is important and providing a reference increases the likelihood of that happening.
> 
> If we would make the changelog URL static without the version in it, then it would be super easy to get to the changelog regardless if people manually put it into the commit body or used tools that do that.

Ideally `meta.changelog` gains more popularity, so we can offload the commit messages mostly to tools like `nix-update` and `nixpkgs-update`.
