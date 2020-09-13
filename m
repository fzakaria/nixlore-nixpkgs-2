From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hacksaw: init as 1.0.4
Date: Sun, 13 Sep 2020 16:43:37 +0000
Message-ID: <97891.c691694954@nixpkgs.nixlore.dev>
In-Reply-To: <97891@nixpkgs.nixlore.dev>
References: <97891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97891#issuecomment-691694954
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please follow [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) and [manual#submitting-changes-making-patches ](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches) and squash the fix-up commits.
> 
> This can be done without `git rebase -i` by doing:
> 
> ```
> git reset HEAD~1                    # move fix-up commits into unstaged
> git add -- pkgs/                    # move changes into staged
> git commit --amend --no-edit        # add changes to previous commit
> git push ... ... --force            # modify current PR branch
> ```
> 
> However, `git rebase -i` is a more powerful alternative, I created a small video demonstrating it's use [here](https://www.youtube.com/watch?v=OR8Q-4PLalc). A more indepth text tutorial can be found [here](https://www.atlassian.com/git/tutorials/rewriting-history/git-rebase)

Done.

I was not aware of which was the proper procedure for nixpkgs. Some projects prefer to keep the commits separate while reviewing and squashing them during the merge.
