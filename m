From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr-102-unwrapped: 102.12.0esr -> 102.13.0esr
Date: Tue, 04 Jul 2023 16:09:45 +0000
Message-ID: <241496.c1620496213@nixpkgs.nixlore.dev>
In-Reply-To: <241496@nixpkgs.nixlore.dev>
References: <241496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241496#issuecomment-1620496213
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-241496-to-release-23.05 origin/release-23.05
cd .worktree/backport-241496-to-release-23.05
git checkout -b backport-241496-to-release-23.05
ancref=$(git merge-base 5aac3cc9ef7304a5cdccba49fb174090ad2636a4 6ca03804b621c2a82ebdd20cc87f6d397dda2e23)
git cherry-pick -x $ancref..6ca03804b621c2a82ebdd20cc87f6d397dda2e23
```
