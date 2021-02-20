From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove system config kernel parameter
Date: Sat, 20 Feb 2021 21:17:27 +0000
Message-ID: <113570.c782750889@nixpkgs.nixlore.dev>
In-Reply-To: <113570@nixpkgs.nixlore.dev>
References: <113570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113570#issuecomment-782750889
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is merged with a merge commit (not a squash-merge), which retains original individual commits in here, so an individual review is possible by looking at the git log, or looking at individual commits from the web interface.

The only thing that's a bit messy here is the "Files changed" tab, in its default view. However, you can also tell GitHub to hide whitespace changes:

![github-whitespace](https://29comwzoq712ml5vj5gf479x-wpengine.netdna-ssl.com/wp-content/uploads/2020/04/github-whitespace.png)

I don't really see what a (partial) revert would help here. The code changes and whitespace changes are in different commits, putting it into separate PRs wouldn't change anything here.
