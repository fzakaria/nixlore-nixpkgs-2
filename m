From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nearcore: 1.29.0 -> 1.29.1
Date: Sun, 20 Nov 2022 12:53:06 +0000
Message-ID: <201919.c1321125771@nixpkgs.nixlore.dev>
In-Reply-To: <201919@nixpkgs.nixlore.dev>
References: <201919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201919#issuecomment-1321125771
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-201919-to-release-22.05 origin/release-22.05
cd .worktree/backport-201919-to-release-22.05
git checkout -b backport-201919-to-release-22.05
ancref=$(git merge-base bf337d217df7446228ee43cd726020cd83b27578 77393e800b3535158d43d63d79e7a22432f1db98)
git cherry-pick -x $ancref..77393e800b3535158d43d63d79e7a22432f1db98
```
