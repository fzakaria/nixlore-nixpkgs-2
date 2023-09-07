From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weggli: init at 0.2.4
Date: Thu, 07 Sep 2023 08:28:43 +0000
Message-ID: <251611.c1709702248@nixpkgs.nixlore.dev>
In-Reply-To: <251611@nixpkgs.nixlore.dev>
References: <251611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251611#issuecomment-1709702248
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-251611-to-release-23.05 origin/release-23.05
cd .worktree/backport-251611-to-release-23.05
git checkout -b backport-251611-to-release-23.05
ancref=$(git merge-base c65cdcadc22d87ea858233fafb510237d3800609 2893230b5084f2ae56fe6e3d6633b33660927187)
git cherry-pick -x $ancref..2893230b5084f2ae56fe6e3d6633b33660927187
```
