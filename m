From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellhub-agent: 0.8.1 -> 0.8.2
Date: Tue, 21 Dec 2021 17:42:38 +0000
Message-ID: <151598.c998972962@nixpkgs.nixlore.dev>
In-Reply-To: <151598@nixpkgs.nixlore.dev>
References: <151598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151598#issuecomment-998972962
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-151598-to-release-21.05 origin/release-21.05
cd .worktree/backport-151598-to-release-21.05
git checkout -b backport-151598-to-release-21.05
ancref=$(git merge-base 8401f08ed31932f75855843907f9e6829327771d 46865ea66f6427a2329dd96bab1b5b82c832227a)
git cherry-pick -x $ancref..46865ea66f6427a2329dd96bab1b5b82c832227a
```
