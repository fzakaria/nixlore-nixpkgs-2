From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/solanum: implement reload and allow config changes
Date: Tue, 15 Jun 2021 23:52:07 +0000
Message-ID: <125019.c861907263@nixpkgs.nixlore.dev>
In-Reply-To: <125019@nixpkgs.nixlore.dev>
References: <125019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125019#issuecomment-861907263
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-125019-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-125019-to-staging-21.05
git checkout -b backport-125019-to-staging-21.05
ancref=$(git merge-base 99d6ee52b1f6b1a887eb6ca7796a3e75a56e60c4 2441e82399ad349bac570cbbe72cfe1b3158cc59)
git cherry-pick -x $ancref..2441e82399ad349bac570cbbe72cfe1b3158cc59
```
