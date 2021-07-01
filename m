From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php80: 8.0.7 -> 8.0.8, php74: 7.4.20 -> 7.4.21
Date: Thu, 01 Jul 2021 13:57:04 +0000
Message-ID: <128881.c872269641@nixpkgs.nixlore.dev>
In-Reply-To: <128881@nixpkgs.nixlore.dev>
References: <128881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128881#issuecomment-872269641
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-128881-to-release-21.05 origin/release-21.05
cd .worktree/backport-128881-to-release-21.05
git checkout -b backport-128881-to-release-21.05
ancref=$(git merge-base bf413e4630a20ad47913501b18d6f25e28009786 4c424870e62a5095896b48a12e9903835f6a5e53)
git cherry-pick -x $ancref..4c424870e62a5095896b48a12e9903835f6a5e53
```
