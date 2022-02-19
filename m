From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] libspf2: Switch to a more supported upstream
Date: Sat, 19 Feb 2022 19:55:23 +0000
Message-ID: <160927.c1046092192@nixpkgs.nixlore.dev>
In-Reply-To: <160927@nixpkgs.nixlore.dev>
References: <160927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160927#issuecomment-1046092192
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems weird to ship a package [...] with `meta.homepage` pointing to
> https://www.libspf2.org/ ...

Agreed. This should be fixed with: https://github.com/NixOS/nixpkgs/pull/160939
I also integrated those meta changes in this backport.

> when it's actually a different code (I don't know the extent of changes in
> the fork) with a different versioning. confused Maybe the fork should be a
> distinct package with a different name?

The fork only contains missing fixes and does not contain any extra feature.
It is a drop-in replacement for maintenance. I think it is reasonable to keep
the package name.

> BTW there is some activity on the original repo with a v1.2.11 supposedly
> fixing the CVEs. It's not a proper tag though...

It is indeed not tagged and that release is not even appearing on the website
of the project at https://www.libspf2.org/download.html.

I tried to contact the author to clarify this but did not receive any reply so
far: https://discourse.nixos.org/t/replacing-a-package-with-my-own-fork/15668/5
