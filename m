From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ferdi: 5.6.4 -> 5.6.5
Date: Sun, 02 Jan 2022 13:31:15 +0000
Message-ID: <152239.c1003716748@nixpkgs.nixlore.dev>
In-Reply-To: <152239@nixpkgs.nixlore.dev>
References: <152239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152239#issuecomment-1003716748
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-152239-to-release-21.11 origin/release-21.11
cd .worktree/backport-152239-to-release-21.11
git checkout -b backport-152239-to-release-21.11
ancref=$(git merge-base 3f50bcc9175796fdcc30d6ade83bfdc18b7e3656 bd41d5ffb7c66e2364c667610b58b25d35d31178)
git cherry-pick -x $ancref..bd41d5ffb7c66e2364c667610b58b25d35d31178
```
