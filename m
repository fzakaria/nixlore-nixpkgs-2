From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icinga2: 2.13.1 -> 2.13.2
Date: Wed, 17 Nov 2021 22:23:42 +0000
Message-ID: <146379.c972152536@nixpkgs.nixlore.dev>
In-Reply-To: <146379@nixpkgs.nixlore.dev>
References: <146379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146379#issuecomment-972152536
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-146379-to-release-21.05 origin/release-21.05
cd .worktree/backport-146379-to-release-21.05
git checkout -b backport-146379-to-release-21.05
ancref=$(git merge-base d01431f9104c9bd0177911c7743da50c95041b39 e0661862ff2098bd018e6eb6d7b3662a5dc02d05)
git cherry-pick -x $ancref..e0661862ff2098bd018e6eb6d7b3662a5dc02d05
```
