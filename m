From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add auto label merge conflicts
Date: Thu, 01 Oct 2020 16:12:30 +0000
Message-ID: <99064.c702242048@nixpkgs.nixlore.dev>
In-Reply-To: <99064@nixpkgs.nixlore.dev>
References: <99064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99064#issuecomment-702242048
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zowoq I think it will be really useful for people to filter PRs for review, so I consider solving this a pretty high priority.

@ryantm is the intention of this change to make reviewers know that there is a merge conflict, or that ther isn't? :) TBH I don't see how ofborg's labeling merge conflicts is not good enough. I'm not strictly against the idea, but considering our API quota, this will not use up ofborg's quota? I hope it won't.

However, I would have been delighted if some bot would have _commented_ on PRs that there is a merge conflict, and hence notify subscribers of the issue, not only silently label there's a merge conflict.
