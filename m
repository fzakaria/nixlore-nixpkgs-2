From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: 2.9.3 -> 2.10.0
Date: Sun, 06 Aug 2023 20:04:05 +0000
Message-ID: <247534.c1666956661@nixpkgs.nixlore.dev>
In-Reply-To: <247534@nixpkgs.nixlore.dev>
References: <247534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247534#issuecomment-1666956661
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-247534-to-release-23.05 origin/release-23.05
cd .worktree/backport-247534-to-release-23.05
git checkout -b backport-247534-to-release-23.05
ancref=$(git merge-base 4ba880f50c0199314d78b1f5ba8c421ad8132118 3555054614dfa8994557d45b495ebc461fccb7ce)
git cherry-pick -x $ancref..3555054614dfa8994557d45b495ebc461fccb7ce
```
