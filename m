From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodejs-{17,16,14,12}_x: security updates
Date: Wed, 12 Jan 2022 16:31:45 +0000
Message-ID: <154474.c1011231599@nixpkgs.nixlore.dev>
In-Reply-To: <154474@nixpkgs.nixlore.dev>
References: <154474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154474#issuecomment-1011231599
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-154474-to-release-21.11 origin/release-21.11
cd .worktree/backport-154474-to-release-21.11
git checkout -b backport-154474-to-release-21.11
ancref=$(git merge-base 943c830a1cf63b0fec8cdbcbbc0b10cbcee5699d d1de6589a4d5e373f9194d956554f951166366d9)
git cherry-pick -x $ancref..d1de6589a4d5e373f9194d956554f951166366d9
```
