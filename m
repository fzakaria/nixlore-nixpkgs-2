From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: restrict pkgsi686Linux to x86_64-linux
Date: Mon, 01 May 2023 12:35:00 +0000
Message-ID: <227510.c1529671023@nixpkgs.nixlore.dev>
In-Reply-To: <227510@nixpkgs.nixlore.dev>
References: <227510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227510#issuecomment-1529671023
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-227510-to-release-22.11 origin/release-22.11
cd .worktree/backport-227510-to-release-22.11
git checkout -b backport-227510-to-release-22.11
ancref=$(git merge-base 3a44e21cb13246e3c0c5081b36a9676d93d389ce 3c6e26b2ee808e3a895a83713904b63ba5dbc3bf)
git cherry-pick -x $ancref..3c6e26b2ee808e3a895a83713904b63ba5dbc3bf
```
