From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugolgst/vimsence: Init at 2020-06-30
Date: Sat, 26 Sep 2020 19:12:05 +0000
Message-ID: <98874.r497025254@nixpkgs.nixlore.dev>
In-Reply-To: <98874@nixpkgs.nixlore.dev>
References: <98874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98874#pullrequestreview-497025254
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please follow [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) and [manual#submitting-changes-making-patches ](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches) and squash the fix-up commits.

I would use `git rebase -i`. I created a small video demonstrating it's use [here](https://www.youtube.com/watch?v=OR8Q-4PLalc). A more indepth text tutorial can be found [here](https://www.atlassian.com/git/tutorials/rewriting-history/git-rebase)

You should have 3 commits:
```
maintainers: add <name>
vimPlugins: update
vimPlugins.vimsence: init at 2020-06-30
```
