From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.0.3 -> 7.0.4
Date: Tue, 19 Jul 2022 07:06:03 +0000
Message-ID: <182044.c1188679525@nixpkgs.nixlore.dev>
In-Reply-To: <182044@nixpkgs.nixlore.dev>
References: <182044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182044#issuecomment-1188679525
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-182044-to-release-22.05 origin/release-22.05
cd .worktree/backport-182044-to-release-22.05
git checkout -b backport-182044-to-release-22.05
ancref=$(git merge-base fa3c3c1a330e52e85f62ff874bc7cc401e087363 48b7d7fc38da565cf259e38fe57412ce616f312e)
git cherry-pick -x $ancref..48b7d7fc38da565cf259e38fe57412ce616f312e
```
