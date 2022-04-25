From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.dropbox: 11.29.0 -> 11.30.0
Date: Mon, 25 Apr 2022 14:20:05 +0000
Message-ID: <169585.c1108640627@nixpkgs.nixlore.dev>
In-Reply-To: <169585@nixpkgs.nixlore.dev>
References: <169585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169585#issuecomment-1108640627
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > but if nixpkgs-review shows that it breaks packages that are maintained, I question that decision.
> 
> The package has not maintainer though, so it is not really being maintained?

`maestral` is maintained (I'm going to try to add myself as maintainer as well), but I would expect a ping to the current maintainer from this PR to give him a chance to address the issues.

Lacking such a ping when things threaten to break I'm not sure how any package maintainer is supposed to know that any dependency of their packages is unmaintained (it looks like this `dropbox` package never even had a maintainer) and that they are in danger of having their things suddenly broken. Again, I don't see why we even bother with `nixpkgs-review` in that case.
