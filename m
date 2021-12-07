From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot + pigeonhole: 2.3.17 -> 2.3.17.1
Date: Tue, 07 Dec 2021 14:23:11 +0000
Message-ID: <149338.c987972243@nixpkgs.nixlore.dev>
In-Reply-To: <149338@nixpkgs.nixlore.dev>
References: <149338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149338#issuecomment-987972243
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-149338-to-release-21.05 origin/release-21.05
cd .worktree/backport-149338-to-release-21.05
git checkout -b backport-149338-to-release-21.05
ancref=$(git merge-base 7bc4ddb88525efc74287bee304c954d27cc26695 0475ca4a3a4fd8b02f742c7c247f2486936ae425)
git cherry-pick -x $ancref..0475ca4a3a4fd8b02f742c7c247f2486936ae425
```
