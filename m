From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-unwrapped: 112.0.2 -> 113.0; firefox-esr-102-unwrapped: 102.10.0esr -> 102.11.0esr
Date: Tue, 09 May 2023 17:36:09 +0000
Message-ID: <230717.c1540591173@nixpkgs.nixlore.dev>
In-Reply-To: <230717@nixpkgs.nixlore.dev>
References: <230717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230717#issuecomment-1540591173
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-230717-to-release-22.11 origin/release-22.11
cd .worktree/backport-230717-to-release-22.11
git checkout -b backport-230717-to-release-22.11
ancref=$(git merge-base a43f655bff33035db8cad239c388a2627033b787 e55674d082075a6706e2d2bcb858cb85107de71a)
git cherry-pick -x $ancref..e55674d082075a6706e2d2bcb858cb85107de71a
```
