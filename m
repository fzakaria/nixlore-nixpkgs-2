From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.8.4 -> 1.8.5
Date: Fri, 17 Sep 2021 21:23:54 +0000
Message-ID: <137869.c922089933@nixpkgs.nixlore.dev>
In-Reply-To: <137869@nixpkgs.nixlore.dev>
References: <137869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137869#issuecomment-922089933
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-137869-to-release-21.05 origin/release-21.05
cd .worktree/backport-137869-to-release-21.05
git checkout -b backport-137869-to-release-21.05
ancref=$(git merge-base f8420fd6df9b70b10b88a66d4bfd085863e2f9d4 04732d7c56c72a5cbb12355df5701d06b971cece)
git cherry-pick -x $ancref..04732d7c56c72a5cbb12355df5701d06b971cece
```
