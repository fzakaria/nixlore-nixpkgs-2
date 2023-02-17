From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xcaddy: 0.3.1 -> 0.3.2, add indeednotjames as maintainer
Date: Fri, 17 Feb 2023 10:33:08 +0000
Message-ID: <215133.c1434445451@nixpkgs.nixlore.dev>
In-Reply-To: <215133@nixpkgs.nixlore.dev>
References: <215133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215133#issuecomment-1434445451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why did you remove the backport label?
> 
> That version bump isn't a breaking change.

We usually only backport bug and security fixes, not regular patch updates. I didn't find anything in the PR body that justified the backport so I removed the backport label as usual.

So the question to ask is ``Why backport it?`` and not ``Why not backport it?``. If you can answer that then feel free to add the label back.

> Hard disagree. We're a large enough project and things like confusing commits that don't focus on what they state they do are not acceptable, IMO.

We don't need to be to strict about commit messages. If people split it then that's fine, if not and the changes are small enough, then that's fine, too. I don't expect people to have the time and motivation to fix their commit messages multiple times unless they are really not that great or completely wrong.

> I was waiting on the other maintainer before merging, why didn't you?

Mostly because the changes are uncontroversial and I didn't want to leave the author in limbo state with their PR.
