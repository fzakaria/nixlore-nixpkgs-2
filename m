From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Mon, 26 Apr 2021 16:30:12 +0000
Message-ID: <118661.c826979492@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-826979492
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good question! My plan is to add backporting automation and then add the direct push action to the release branch as well.

OK, I fully agree with that. I have a follow-up question then: do you plan to remove the action after the 21.05 branchoff from the new release branch if no automation is available until then (IIRC it's not so far to branch-off).

And, does it make sense then to file a PR where I alter the wording to make it clear that backports via a push are fine *until* we have the necessary automation?
