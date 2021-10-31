From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [invalid] Update default gcc from 10 to 11
Date: Sun, 31 Oct 2021 12:16:39 +0000
Message-ID: <143950.c955689127@nixpkgs.nixlore.dev>
In-Reply-To: <143950@nixpkgs.nixlore.dev>
References: <143950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143950#issuecomment-955689127
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that flooding the issue tracker with these kinds of issues is rather counter-productive.

If they are useless I can close them and start chipping pull requests with fixes one by one. I don't see how I can signal other maintainers' help fixing the problems. I assume at least some of them are interested in doing some work.

> In the past, we usually created a Hydra jobset and a branch (ahead of staging-next), did Compare to staging-next inside a jobset-eval and fixed all packages that are broken on the feature-branch, but not on staging-next. After a rebase against staging, it can be merged into staging.

As an outside observer It's not clear to me how maintainers are communicated in this case if not through issues.
