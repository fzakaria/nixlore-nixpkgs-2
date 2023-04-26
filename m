From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armcord: 3.1.6 -> 3.1.7
Date: Wed, 26 Apr 2023 09:46:11 +0000
Message-ID: <227937.c1523115893@nixpkgs.nixlore.dev>
In-Reply-To: <227937@nixpkgs.nixlore.dev>
References: <227937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227937#issuecomment-1523115893
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-227937-to-release-22.11 origin/release-22.11
cd .worktree/backport-227937-to-release-22.11
git checkout -b backport-227937-to-release-22.11
ancref=$(git merge-base 414e10385a7682218eb123066199dacfc1ed082d 83765a4a84cca6fcd0f64b19941542efe1869f0c)
git cherry-pick -x $ancref..83765a4a84cca6fcd0f64b19941542efe1869f0c
```
