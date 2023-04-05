From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixops_unstable: mark cryptography insecure
Date: Wed, 05 Apr 2023 00:19:07 +0000
Message-ID: <224434.c1496759602@nixpkgs.nixlore.dev>
In-Reply-To: <224434@nixpkgs.nixlore.dev>
References: <224434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224434#issuecomment-1496759602
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-224434-to-release-22.11 origin/release-22.11
cd .worktree/backport-224434-to-release-22.11
git checkout -b backport-224434-to-release-22.11
ancref=$(git merge-base 28031f75796b1fb4ed9b7a26491666b26bb3e21a f2bb0266c1f14f077aed5659fa1f1ed3c386a74c)
git cherry-pick -x $ancref..f2bb0266c1f14f077aed5659fa1f1ed3c386a74c
```
