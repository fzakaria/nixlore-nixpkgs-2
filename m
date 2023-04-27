From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-ptb: 0.0.41 -> 0.0.42
Date: Thu, 27 Apr 2023 10:19:07 +0000
Message-ID: <228140.c1525385032@nixpkgs.nixlore.dev>
In-Reply-To: <228140@nixpkgs.nixlore.dev>
References: <228140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228140#issuecomment-1525385032
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-228140-to-release-22.11 origin/release-22.11
cd .worktree/backport-228140-to-release-22.11
git checkout -b backport-228140-to-release-22.11
ancref=$(git merge-base acc386e5217f61610b418a0a8b5cd022774ad8cb a9ee8a268c2424c4261fed32b5e0b564876bc0c6)
git cherry-pick -x $ancref..a9ee8a268c2424c4261fed32b5e0b564876bc0c6
```
