From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Mark broken kernel packages for Linux 5.18
Date: Wed, 25 May 2022 12:34:10 +0000
Message-ID: <174103.c1137183802@nixpkgs.nixlore.dev>
In-Reply-To: <174103@nixpkgs.nixlore.dev>
References: <174103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174103#issuecomment-1137183802
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-174103-to-release-21.11 origin/release-21.11
cd .worktree/backport-174103-to-release-21.11
git checkout -b backport-174103-to-release-21.11
ancref=$(git merge-base eea55023636c0367942b18a15a7164323ecfa6e4 d7446ec4678e97e7f80023d1e6a788d3c4894a2b)
git cherry-pick -x $ancref..d7446ec4678e97e7f80023d1e6a788d3c4894a2b
```
