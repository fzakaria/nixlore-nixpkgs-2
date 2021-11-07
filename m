From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust: Organize
Date: Sun, 07 Nov 2021 19:52:55 +0000
Message-ID: <144193.c962670389@nixpkgs.nixlore.dev>
In-Reply-To: <144193@nixpkgs.nixlore.dev>
References: <144193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144193#issuecomment-962670389
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-144193-to-release-21.05 origin/release-21.05
cd .worktree/backport-144193-to-release-21.05
git checkout -b backport-144193-to-release-21.05
ancref=$(git merge-base 3b0bff383f8e894b1ee7a30b62c8b727a68511df 18ed048c7b27e288a6c9ba894790a7e67ed5080d)
git cherry-pick -x $ancref..18ed048c7b27e288a6c9ba894790a7e67ed5080d
```
