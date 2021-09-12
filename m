From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: 10.7.6 -> 10.7.7
Date: Sun, 12 Sep 2021 16:40:51 +0000
Message-ID: <136857.c917669168@nixpkgs.nixlore.dev>
In-Reply-To: <136857@nixpkgs.nixlore.dev>
References: <136857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136857#issuecomment-917669168
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-136857-to-release-21.05 origin/release-21.05
cd .worktree/backport-136857-to-release-21.05
git checkout -b backport-136857-to-release-21.05
ancref=$(git merge-base cdbc8c9fb1aeb198e20a63782c0e8b40155afce8 4843df81766903c6af7b9641f41c42790fd270ba)
git cherry-pick -x $ancref..4843df81766903c6af7b9641f41c42790fd270ba
```
