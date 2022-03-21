From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable BPF_UNPRIV_DEFAULT_OFF in 5.15
Date: Mon, 21 Mar 2022 14:23:54 +0000
Message-ID: <165043.c1073962458@nixpkgs.nixlore.dev>
In-Reply-To: <165043@nixpkgs.nixlore.dev>
References: <165043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165043#issuecomment-1073962458
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-165043-to-release-21.11 origin/release-21.11
cd .worktree/backport-165043-to-release-21.11
git checkout -b backport-165043-to-release-21.11
ancref=$(git merge-base e73b01f93a6ca0b689865861bc79b25d49961ae2 3132fcfec3f648091d651c5f86af0dfd804a6397)
git cherry-pick -x $ancref..3132fcfec3f648091d651c5f86af0dfd804a6397
```
