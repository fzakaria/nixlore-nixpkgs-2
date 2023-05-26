From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 24.0.1 -> 24.1
Date: Fri, 26 May 2023 18:23:32 +0000
Message-ID: <232851.c1564762531@nixpkgs.nixlore.dev>
In-Reply-To: <232851@nixpkgs.nixlore.dev>
References: <232851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232851#issuecomment-1564762531
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-232851-to-release-23.05 origin/release-23.05
cd .worktree/backport-232851-to-release-23.05
git checkout -b backport-232851-to-release-23.05
ancref=$(git merge-base 5dcb4a7ab75229fcd4b98e9cc84f21ac63787f12 2dfec9ca750d68af9a7237fe12d151d70b48055f)
git cherry-pick -x $ancref..2dfec9ca750d68af9a7237fe12d151d70b48055f
```
