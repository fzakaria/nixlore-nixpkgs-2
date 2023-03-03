From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-ndk: allow -no-pie
Date: Fri, 03 Mar 2023 11:58:07 +0000
Message-ID: <216956.c1453424644@nixpkgs.nixlore.dev>
In-Reply-To: <216956@nixpkgs.nixlore.dev>
References: <216956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216956#issuecomment-1453424644
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-216956-to-release-22.11 origin/release-22.11
cd .worktree/backport-216956-to-release-22.11
git checkout -b backport-216956-to-release-22.11
ancref=$(git merge-base 1d1688bb211d4fac99efedf70afc23934b1cbf4b bd4cdf346c0e43f56b1055fc649b9e9987acd601)
git cherry-pick -x $ancref..bd4cdf346c0e43f56b1055fc649b9e9987acd601
```
