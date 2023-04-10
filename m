From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: 3.25.3 -> 3.26.2
Date: Mon, 10 Apr 2023 17:24:17 +0000
Message-ID: <224368.c1502086616@nixpkgs.nixlore.dev>
In-Reply-To: <224368@nixpkgs.nixlore.dev>
References: <224368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224368#issuecomment-1502086616
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation! I didn't want to add lengthy explanations to the Discourse post since people seldom add such comments to their posts there, and I didn't want to add noise to the thread. If explanations/comments in posts are appreciated I'll be happy to add them in the future.

> There are not too much people out there that have suitable machines to test Darwin builds. This is the main reason people are cautious to commit this PR, I suppose.

I didn't see this as a major blocker to this particular PR as this has occurred in the past (as mentioned in your comment here: https://github.com/NixOS/nixpkgs/pull/206799#issuecomment-1364585359) and it will occur in the future again since nothing about CMake updates changes the LLVM timeout. If the LLVM timeout is reason to delay CMake updates for some time, I think the situation should be improved in the future.
If it would help, maybe I can look into somehow circumventing the timeout and allowing to build at least `cmakeMinimal` on Darwin, e.g. by somehow using another LLVM version. I didn't look into this any further previously as I'm assuming that smaller PRs to staging are preferred over larger PRs.

> Also this tool generates a lot of potential rebuilds, and not everyone has powerful machines to test such rebuilds. (Indeed I believe no one truly has.)

I mean, that's why staging exists, right?
