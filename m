From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: 3.5.0 -> 3.5.1
Date: Sat, 09 Apr 2022 14:31:48 +0000
Message-ID: <167945.c1094044123@nixpkgs.nixlore.dev>
In-Reply-To: <167945@nixpkgs.nixlore.dev>
References: <167945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167945#issuecomment-1094044123
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-167945-to-release-21.11 origin/release-21.11
cd .worktree/backport-167945-to-release-21.11
git checkout -b backport-167945-to-release-21.11
ancref=$(git merge-base 26b32f1b24cb03f63c9868b0983c7eb38f0f63fd 321e2c8ca708087fab465f6fc2552b273d74e12e)
git cherry-pick -x $ancref..321e2c8ca708087fab465f6fc2552b273d74e12e
```
