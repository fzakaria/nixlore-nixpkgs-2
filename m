From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui 8.1.1 -> 8.2.0
Date: Tue, 05 Oct 2021 21:08:58 +0000
Message-ID: <139235.c934838409@nixpkgs.nixlore.dev>
In-Reply-To: <139235@nixpkgs.nixlore.dev>
References: <139235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139235#issuecomment-934838409
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-139235-to-release-21.05 origin/release-21.05
cd .worktree/backport-139235-to-release-21.05
git checkout -b backport-139235-to-release-21.05
ancref=$(git merge-base 972780a09b97b089f51297992bcd9c5a793a513b 994305b3c3401c8f5898df2842dabb92d424b46d)
git cherry-pick -x $ancref..994305b3c3401c8f5898df2842dabb92d424b46d
```
