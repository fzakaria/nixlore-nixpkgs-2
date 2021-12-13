From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: 1.2.6-0 -> 1.2.7-0
Date: Mon, 13 Dec 2021 13:51:18 +0000
Message-ID: <149497.c992495301@nixpkgs.nixlore.dev>
In-Reply-To: <149497@nixpkgs.nixlore.dev>
References: <149497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149497#issuecomment-992495301
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was short on time when I replied last. I wanted to give you a more detailed response.

> I thought I did update the commit when I changed the title of the pull request - but just now seeing those are separate

Sometimes pull requests are [squashed](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/about-merge-methods-on-github#squashing-your-merge-commits) when merged (and use the text from the PR for the squash commit), sometimes each of the commits stay the same. I realized In this PR's case, it should be super simple to squash when merging and use the PR title as the commit message -- which is why I've approved it before the commit message is edited.

>  I thought it was "bad form" to change a commit msg once pushed to a public repo.

In general I'd agree with this -- but the key difference is that your commits are being put in the 'snkgak/nixpkgs' project which isn't particularly a public project. That's your personal fork where you can do whatever you want. Changing commit history for a public project where others might have a copy of it would probably be 'bad form', but you changing the commit history of your fork only affects you and should be fine.

As far as editing commits go, `git rebase` is also a great way to reword, re-order, or edit the commit history of your projects. I found this document particularly helpful when I was learning: https://git-rebase.io/

Please reach out if you have any more questions :)
