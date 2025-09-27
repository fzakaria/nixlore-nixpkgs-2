From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Sat, 27 Sep 2025 15:17:35 +0000
Message-ID: <103997.c3341853768@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-3341853768
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The last open PR was merged.
> 
> Now we can wait until it is merged from staging to master ([status](https://nixpk.gs/pr-tracker.html?pr=132359)) and then check if anything is left.
> 
> Then Nix can get changed to actually use this values, e.g. for the `packages.json` which is used by Repology.
> 
> Thanks to everyone involved!

@davidak I think I hit exactly this in a recent packaging effort of mine.
How would you suggest to procede with a PR solving #446641?

I think the most straight forward thing to do would be using pname and version instead of splitting them from name, in case they are available?
