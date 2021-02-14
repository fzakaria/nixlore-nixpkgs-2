From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/rebase.yml: rebase for multiple branches
Date: Sun, 14 Feb 2021 00:24:57 +0000
Message-ID: <110843.c778698635@nixpkgs.nixlore.dev>
In-Reply-To: <110843@nixpkgs.nixlore.dev>
References: <110843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110843#issuecomment-778698635
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once we've used this for a couple of weeks without any problems I'll see about getting a token added to the repo so we can drop the `close/reopen` hack.

I've added a check for `Allow edits .. by maintainers` / `maintainer_can_modify` as it seems like it might be a common error, some of the other failures look like problems with the `gh` tool itself or the runners environment.
