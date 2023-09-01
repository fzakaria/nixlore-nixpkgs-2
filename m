From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fh: init at 0.1.1
Date: Fri, 01 Sep 2023 21:51:57 +0000
Message-ID: <252807.c1703354219@nixpkgs.nixlore.dev>
In-Reply-To: <252807@nixpkgs.nixlore.dev>
References: <252807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252807#issuecomment-1703354219
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-252807-to-release-23.05 origin/release-23.05
cd .worktree/backport-252807-to-release-23.05
git checkout -b backport-252807-to-release-23.05
ancref=$(git merge-base 469b34a242dab7e989cc7993513c7a3e7649f7b9 2e6b5143efe6f62ffcd641611f4cae7154b95b91)
git cherry-pick -x $ancref..2e6b5143efe6f62ffcd641611f4cae7154b95b91
```
