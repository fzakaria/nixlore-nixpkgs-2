From: "ryanswrt" <ryanswrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix: python3Packages.tblite by fixing the fortan deps pkgconfig and adding a patch to include multicharge to meson deps
Date: Thu, 30 Mar 2023 10:57:22 +0000
Message-ID: <223883.c1490099268@nixpkgs.nixlore.dev>
In-Reply-To: <223883@nixpkgs.nixlore.dev>
References: <223883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223883#issuecomment-1490099268
X-GitHub-Login: ryanswrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Done, I hope :)
> 
> Ah, not exactly, I am afraid grimacing Now its one commit for all packages, instead of one per package. Sorry for the trouble confused Basically something like such a list of commits
> 
>     * dftd4: fix pkg-config
> 
>     * mctc-lib: fix pkg-config
> 
>     * mstore: fix pkg-config
> 
>     * multicharge: fix pkg-config
> 
>     * simple-dftd3: fix pkg-config
> 
>     * tblite: fix python module
> 
> 
> If you wish I could also do this, if you allow me to push to your branch in the PR settings, [see here](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/working-with-forks/allowing-changes-to-a-pull-request-branch-created-from-a-fork)
> 
> @markuskowa could you merge this when done?

Done - if there's anything else. the "allow edits and access to secrets by maintainers" is checked, not sure if there's another setting to enable edits?
