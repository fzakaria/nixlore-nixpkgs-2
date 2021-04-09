From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Fri, 09 Apr 2021 20:09:44 +0000
Message-ID: <118661.c816939940@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-816939940
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I support this absolutely.

Even as a release manager, there's very few instances where I should be pushing directly (`git tag` and creating a release branch). Otherwise all "work" should really follow a PR process. Even when doing release notes, it was nice for others to find some mistakes I may have overlooked. No one is perfect, pull requests are a great to "improve" the quality of nixpkgs. If we had a proportional number of members with commit access, I would even go so far to say that you wouldn't be able to merge your own PR. However, this is a mostly volunteer organization, and people's free time is precious.

Also, nixpkgs conventions are subject to change over time as we develop better practices for packaging using nix. Some conventions which were acceptable long ago may not be now, as with https://github.com/NixOS/nixpkgs/pull/109461.
