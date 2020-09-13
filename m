From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hacksaw: init as 1.0.4
Date: Sun, 13 Sep 2020 16:48:25 +0000
Message-ID: <97891.c691695460@nixpkgs.nixlore.dev>
In-Reply-To: <97891@nixpkgs.nixlore.dev>
References: <97891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97891#issuecomment-691695460
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I was not aware of which was the proper procedure for nixpkgs. Some projects prefer to keep the commits separate while reviewing and squashing them during the merge.
> 
> In general, you can think of it as, "If there was a regression, can we use `git bisect` to pinpoint it without too much trouble?".

I was referring to using the [github feature](https://docs.github.com/en/github/collaborating-with-issues-and-pull-requests/about-pull-request-merges#squash-and-merge-your-pull-request-commits) to do the squash when you merge, which means that the commits can be kept separate while reviewing, but appearing as a single commit when pushed to master. This way `git bisect` will still work as expected.
