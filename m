From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupeguru: Fix build
Date: Sun, 11 Oct 2020 01:39:29 +0000
Message-ID: <99076.c706636023@nixpkgs.nixlore.dev>
In-Reply-To: <99076@nixpkgs.nixlore.dev>
References: <99076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99076#issuecomment-706636023
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, you started making code suggestions, where you have to expect people pushing the "commmit" button resulting in a commit to the PR... man_shrugging 

I usually make the edits locally, re-build the package. Doing those changes locally are easier

> And I don't really understand what's the point, since one can simply squash when merging here on GitHub, avoiding re-evaluation of ofborg?!

It's not for your benefit, it's for the benefit of those reviewing your PR. I'm sacrificing my free time to review the changes. In general, it's not very rewarding to do reviews.
I get 20-120 github notifications in a day. Having to spend additional time "cleaning up" after others contributes burn out.

Not to mention that your PR just "happens" to be only one commit, so squashing happens to be a possibility in this one instance.

The [nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#submitting-changes-making-patches) uses the term "logical units"; the term is vague, but it allows for the flexibility needed when doing non-conventional changes. In any case, I don't think a comment and some formatting warrants a separate commit.
