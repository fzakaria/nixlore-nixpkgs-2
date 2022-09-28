From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.13.1 -> 0.14.0
Date: Wed, 28 Sep 2022 10:56:08 +0000
Message-ID: <188312.c1260735072@nixpkgs.nixlore.dev>
In-Reply-To: <188312@nixpkgs.nixlore.dev>
References: <188312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188312#issuecomment-1260735072
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-188312-to-release-22.05 origin/release-22.05
cd .worktree/backport-188312-to-release-22.05
git checkout -b backport-188312-to-release-22.05
ancref=$(git merge-base f3d0897be466aa09a37f6bf59e62c360c3f9a6cc 5c7f600e6728b64dc4b83d7712f1221cb556ff0f)
git cherry-pick -x $ancref..5c7f600e6728b64dc4b83d7712f1221cb556ff0f
```
