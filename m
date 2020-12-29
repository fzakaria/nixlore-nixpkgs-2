From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Xonotic fix 2
Date: Tue, 29 Dec 2020 04:14:16 +0000
Message-ID: <90282.r559370902@nixpkgs.nixlore.dev>
In-Reply-To: <90282@nixpkgs.nixlore.dev>
References: <90282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90282#pullrequestreview-559370902
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the cleanup. The new diff doesn't break any existing functionality, so that's a big step.
I still find it difficult to fully understand each change. IMO the three new features you mentioned should be split up into different commits, or even into seperate PRs.


Also note this paragraph from CONTRIBUTING.md:

> ### Writing good commit messages
> In addition to writing properly formatted commit messages, it's important to include relevant information so other developers can later understand why a change was made. While this information usually can be found by digging code, mailing list/Discourse archives, pull request discussions or upstream changes, it may require a lot of work.

"Fix a couple of issues" tells me exactly nothing about what was done or why.
