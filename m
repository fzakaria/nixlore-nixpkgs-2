From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow: 2.4.1 -> 2.4.2
Date: Wed, 28 Jul 2021 23:35:01 +0000
Message-ID: <131144.c888688376@nixpkgs.nixlore.dev>
In-Reply-To: <131144@nixpkgs.nixlore.dev>
References: <131144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131144#issuecomment-888688376
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-131144-to-release-21.05 origin/release-21.05
cd .worktree/backport-131144-to-release-21.05
git checkout -b backport-131144-to-release-21.05
ancref=$(git merge-base 2129356a6405cc342e860d87623d3823e8ee3b8c 98fa0f29bc394e3f9048ae18376b4ce08254fe7e)
git cherry-pick -x $ancref..98fa0f29bc394e3f9048ae18376b4ce08254fe7e
```
