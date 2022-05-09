From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3: revert some old darwin hacks
Date: Mon, 09 May 2022 02:21:50 +0000
Message-ID: <157775.c1120567023@nixpkgs.nixlore.dev>
In-Reply-To: <157775@nixpkgs.nixlore.dev>
References: <157775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157775#issuecomment-1120567023
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-157775-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-157775-to-staging-21.11
git checkout -b backport-157775-to-staging-21.11
ancref=$(git merge-base dad3290124d0692308b4d7065afc63c98e219217 68d828f64ca8cde5dbe85c55ca6563f92482cd4e)
git cherry-pick -x $ancref..68d828f64ca8cde5dbe85c55ca6563f92482cd4e
```
