From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyradio: add requests and dnspython modules
Date: Sun, 20 Feb 2022 14:28:38 +0000
Message-ID: <151584.c1046249905@nixpkgs.nixlore.dev>
In-Reply-To: <151584@nixpkgs.nixlore.dev>
References: <151584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151584#issuecomment-1046249905
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can, but I don't know how. Do you have perhaps a trusted link where it shows how to do that? Afterwards you just have to give me a few days time :)

This is not an easy scenario if you are not too comfortable with Git usage.

[See this post for an example](https://verdantfox.com/blog/view/how-to-git-rebase-mainmaster-onto-your-feature-branch-even-with-merge-conflicts) on how to rebase your branch onto master and resolving conflicts that may arise after each of your 3 commits.

`origin` may not be the name of your remote, and you may have more than one remote (one for your own nixpkgs fork and one for NixOS/nixpkgs repo). Check with `git remote -v`.

You will also need to rewrite the commit message of your 1st commit because it will only do the patching on `pyradio/config.`
Use [interactive rebase of your local branch](https://www.atlassian.com/git/tutorials/rewriting-history#git-rebase-i) (reword option for the commit that needs it) in order to do that.
