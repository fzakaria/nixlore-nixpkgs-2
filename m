From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{desktop,web}: 1.11.38 -> 1.11.40
Date: Thu, 31 Aug 2023 17:10:16 +0000
Message-ID: <252334.c1701436841@nixpkgs.nixlore.dev>
In-Reply-To: <252334@nixpkgs.nixlore.dev>
References: <252334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252334#issuecomment-1701436841
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-252334-to-release-23.05 origin/release-23.05
cd .worktree/backport-252334-to-release-23.05
git checkout -b backport-252334-to-release-23.05
ancref=$(git merge-base c82284279d8134bd30a42f8187c074fbf6c2fd2b 3a573127fd6d53a4ff4cbafb3e8a1111fdf9a71d)
git cherry-pick -x $ancref..3a573127fd6d53a4ff4cbafb3e8a1111fdf9a71d
```
