From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 3.0.3 -> 3.1.0
Date: Mon, 24 Jan 2022 15:22:16 +0000
Message-ID: <156297.c1020214276@nixpkgs.nixlore.dev>
In-Reply-To: <156297@nixpkgs.nixlore.dev>
References: <156297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156297#issuecomment-1020214276
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-156297-to-release-21.11 origin/release-21.11
cd .worktree/backport-156297-to-release-21.11
git checkout -b backport-156297-to-release-21.11
ancref=$(git merge-base 8f3c7d0ae3cd8e0590cdde598a3cb4d062d62812 86cc0e8fc272cf4aeaf44acbf83ce5f2590aa3b8)
git cherry-pick -x $ancref..86cc0e8fc272cf4aeaf44acbf83ce5f2590aa3b8
```
