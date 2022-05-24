From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoom-us: 5.9.6.2225 -> 5.10.4.2845 on x86_64-linux
Date: Tue, 24 May 2022 09:13:07 +0000
Message-ID: <173474.c1135622228@nixpkgs.nixlore.dev>
In-Reply-To: <173474@nixpkgs.nixlore.dev>
References: <173474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173474#issuecomment-1135622228
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-173474-to-release-21.11 origin/release-21.11
cd .worktree/backport-173474-to-release-21.11
git checkout -b backport-173474-to-release-21.11
ancref=$(git merge-base 5253e41f4005b555f7fc0e3816ac07d3b3d82de5 fa585a07f65f4ee954758c67db6c75463a6f6560)
git cherry-pick -x $ancref..fa585a07f65f4ee954758c67db6c75463a6f6560
```
