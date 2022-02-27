From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archivy: 1.6.1 -> 1.7.1
Date: Sun, 27 Feb 2022 20:41:02 +0000
Message-ID: <155479.c1053674309@nixpkgs.nixlore.dev>
In-Reply-To: <155479@nixpkgs.nixlore.dev>
References: <155479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155479#issuecomment-1053674309
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-155479-to-release-21.11 origin/release-21.11
cd .worktree/backport-155479-to-release-21.11
git checkout -b backport-155479-to-release-21.11
ancref=$(git merge-base 722fe9809f0fa38919c750814affb2321cb5ed27 ea7ff89d2cc3790ba087a17d14d807bd04881f8a)
git cherry-pick -x $ancref..ea7ff89d2cc3790ba087a17d14d807bd04881f8a
```
