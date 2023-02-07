From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add multiple versions
Date: Tue, 07 Feb 2023 14:45:03 +0000
Message-ID: <214026.c1420893271@nixpkgs.nixlore.dev>
In-Reply-To: <214026@nixpkgs.nixlore.dev>
References: <214026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214026#issuecomment-1420893271
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would appreciate it if you could restore the 1.23 derivation because that's the one I'd need right now 
> If we wait too much, 1.23 will disappear before I can fix it! cry

Don't cry, just learn Nix. No package really disappears.

You can always use any past versions already, you just need to add a new input to your flake referencing the commit, and inherit package from that. Nix magic.

> and, after all, the job was already done, so why not?

I deleted it. -.-
Just added back. :)

> I noticed that most packages are a bit outdated, but I think it would be better to just merge this foundational PR, so we can do further updates later in smaller PRs, one by one.

Yes...

> 1 would work in practice, but K8s docs tell you to update to the latest patch version before introducing minor version number skew... again, in reality, it rarely matters.

I've been meaning to get to this PR for a week already. K3s is a priority for me because I use it in my Pi cluster. But time is limited. I or euank may bump it on and off, but it is not guaranteed.
For a perfect legacy support in K3s, consider participating and bumping it yourself. It is not that hard.

> I also think that the latest patch upgrade probably is not necessary... 

Questions really is to whom...

> but TBH k8s is so complex and important that I prefer to be extra cautious here. sweat_smile

No doubt.
