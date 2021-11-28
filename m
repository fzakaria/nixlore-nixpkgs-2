From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php74: 7.4.25 -> 7.4.26, php80: 8.0.12 -> 8.0.13
Date: Sun, 28 Nov 2021 14:48:00 +0000
Message-ID: <146488.c981098142@nixpkgs.nixlore.dev>
In-Reply-To: <146488@nixpkgs.nixlore.dev>
References: <146488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146488#issuecomment-981098142
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-146488-to-release-21.05 origin/release-21.05
cd .worktree/backport-146488-to-release-21.05
git checkout -b backport-146488-to-release-21.05
ancref=$(git merge-base 9aecabdf89ba3ebdc556e6d74a93604ad198e97b cede244af9bbda364b2f27892984d78923d5a6ed)
git cherry-pick -x $ancref..cede244af9bbda364b2f27892984d78923d5a6ed
```
