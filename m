From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.7.5 -> 2.8.0
Date: Thu, 22 Jul 2021 07:44:54 +0000
Message-ID: <128219.c884717515@nixpkgs.nixlore.dev>
In-Reply-To: <128219@nixpkgs.nixlore.dev>
References: <128219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128219#issuecomment-884717515
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-128219-to-release-21.05 origin/release-21.05
cd .worktree/backport-128219-to-release-21.05
git checkout -b backport-128219-to-release-21.05
ancref=$(git merge-base 85ff485ca9becc34b4fbee1e254f9c239771650b f287805fafbf9f9b3ad024a35db6b81dad76f491)
git cherry-pick -x $ancref..f287805fafbf9f9b3ad024a35db6b81dad76f491
```
