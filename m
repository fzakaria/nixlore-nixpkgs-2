From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frescobaldi: 3.1.3 -> 3.2
Date: Mon, 12 Jun 2023 09:29:11 +0000
Message-ID: <214013.c1586952528@nixpkgs.nixlore.dev>
In-Reply-To: <214013@nixpkgs.nixlore.dev>
References: <214013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214013#issuecomment-1586952528
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-214013-to-release-23.05 origin/release-23.05
cd .worktree/backport-214013-to-release-23.05
git checkout -b backport-214013-to-release-23.05
ancref=$(git merge-base 5e6ed1c0c7ab23a4f42df4f8392cbbaadd8e2844 8e374f7c687d78f25ed03d908f38334fbf41bf39)
git cherry-pick -x $ancref..8e374f7c687d78f25ed03d908f38334fbf41bf39
```
