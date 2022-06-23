From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conmon: update git sha after upstream v2.1.2 retag
Date: Thu, 23 Jun 2022 19:47:52 +0000
Message-ID: <178786.c1164804543@nixpkgs.nixlore.dev>
In-Reply-To: <178786@nixpkgs.nixlore.dev>
References: <178786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178786#issuecomment-1164804543
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-178786-to-release-22.05 origin/release-22.05
cd .worktree/backport-178786-to-release-22.05
git checkout -b backport-178786-to-release-22.05
ancref=$(git merge-base a9bbbc8238e27384db4d5ac56aa786e4c8e40882 694494c455f5cc21537bbec056c8163b053d5d4e)
git cherry-pick -x $ancref..694494c455f5cc21537bbec056c8163b053d5d4e
```
