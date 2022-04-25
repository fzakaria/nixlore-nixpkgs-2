From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.dropbox: 11.29.0 -> 11.30.0
Date: Mon, 25 Apr 2022 14:25:31 +0000
Message-ID: <169585.c1108647440@nixpkgs.nixlore.dev>
In-Reply-To: <169585@nixpkgs.nixlore.dev>
References: <169585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169585#issuecomment-1108647440
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > but if nixpkgs-review shows that it breaks packages that are maintained, I question that decision.
> > 
> > 
> > The package has not maintainer though, so it is not really being maintained?
> 
> `maestral` is maintained (I'm going to try to add myself as maintainer as well), but I would expect a ping to the current maintainer from this PR to give him a chance to address the issues.
> 
> Lacking such a ping when things threaten to break I'm not sure how any package maintainer is supposed to know that any dependency of their packages is unmaintained (it looks like this `dropbox` package never even had a maintainer) and that they are in danger of having their things suddenly broken. Again, I don't see why we even bother with `nixpkgs-review` in that case.

We sadly have tons of issues with how PR are handled in nixpkgs right now, and also we have many different committers and not all of them are synced with the best practices. You are right that it is a mess, but you also have to have some empathy considering how difficult is to manage a repository of this size.

You have a good point though, maybe we should ping the maintainers from a package if their dependency is broken. However we need to have some automated way to do this. Passing this as responsibility for the committers, that will look for dozens of packages a day, is not really scalable. This looks like a good improvement for the @r-ryantm. Would something similar as this be possible @ryantm ?
