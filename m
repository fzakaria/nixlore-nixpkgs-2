From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Wed, 27 Oct 2021 12:16:06 +0000
Message-ID: <118661.c952864531@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-952864531
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>As for pushing it I'm not sure what mechanism you'd use to create a merge commit using github.com then push it manually to master?

Actually, it's an interesting idea… create a fork, re-PR someone the branch to your fork (I think admins can PR other people's branches towards their repostory), merge on GitHub, push to the upstream as merge.

But that would be incredibly out of character… And Github actions getting broken data again would be quite on-character for Github.
