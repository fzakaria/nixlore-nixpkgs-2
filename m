From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.57.1 -> 1.58.0
Date: Mon, 12 Jul 2021 18:46:06 +0000
Message-ID: <129901.c878509607@nixpkgs.nixlore.dev>
In-Reply-To: <129901@nixpkgs.nixlore.dev>
References: <129901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129901#issuecomment-878509607
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-129901-to-release-21.05 origin/release-21.05
cd .worktree/backport-129901-to-release-21.05
git checkout -b backport-129901-to-release-21.05
ancref=$(git merge-base 8743b115bbac05b0dd802149594c747bbab1de26 a88d1e5c182a70b18c585dc329640e87accb0d9c)
git cherry-pick -x $ancref..a88d1e5c182a70b18c585dc329640e87accb0d9c
```
