From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3{8,9}: fix sitePackages
Date: Sun, 26 Feb 2023 23:40:02 +0000
Message-ID: <217558.c1445501344@nixpkgs.nixlore.dev>
In-Reply-To: <217558@nixpkgs.nixlore.dev>
References: <217558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217558#issuecomment-1445501344
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-217558-to-release-22.11 origin/release-22.11
cd .worktree/backport-217558-to-release-22.11
git checkout -b backport-217558-to-release-22.11
ancref=$(git merge-base 4ef8ffa6c19935a8e2dc60ed01c882cf574352f1 e4dd2b8ca0269c0d283f4f74ccfe9bec082b3563)
git cherry-pick -x $ancref..e4dd2b8ca0269c0d283f4f74ccfe9bec082b3563
```
