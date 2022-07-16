From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update bottles to 2022.7.14-brescia-1
Date: Sat, 16 Jul 2022 12:56:17 +0000
Message-ID: <181501.c1186178330@nixpkgs.nixlore.dev>
In-Reply-To: <181501@nixpkgs.nixlore.dev>
References: <181501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181501#issuecomment-1186178330
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > While automatic update using `passthru.UpdateScript` was removed
> 
> That not true. I removed the over complicated updater in [d002c9f](https://github.com/NixOS/nixpkgs/commit/d002c9f58f2e63cb2548ee6649d9deb310788818) which wasn't necessary at all. Since r-ryantm also uses nix-update there was also no need to replace it.
> 
> > you need to wait while we will "get auto updates from r-rynatm"
> 
> That's wrong. You can always create an update PR yourself by running `nix-update bottles` or by manually update the package and create a PR with that.
> 
> r-ryantm goes through all packages so it can sometimes take a few days until the update PR is created.
> 
> Also nix-update is very lightweight with minimal dependencies, so there is not really a reason to not use it. It also does not require any kind of token or authentication.

Bottles [2022.6.14-brescia](https://github.com/bottlesdevs/Bottles/releases/tag/2022.6.14-brescia) the version released after the one currently present in nixpkgs, was released on June 13. Over one month has passed, so something about the auto-updater isn't working.
