From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emote: init at 2.0.0
Date: Sat, 21 Aug 2021 13:16:54 +0000
Message-ID: <134096.c903115257@nixpkgs.nixlore.dev>
In-Reply-To: <134096@nixpkgs.nixlore.dev>
References: <134096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134096#issuecomment-903115257
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-134096-to-release-21.05 origin/release-21.05
cd .worktree/backport-134096-to-release-21.05
git checkout -b backport-134096-to-release-21.05
ancref=$(git merge-base 80ae7f062777302ac6bdb0c07cfe3cb769977177 20f1be7ab7b3f83b75fe9a009549bc28dcf033c8)
git cherry-pick -x $ancref..20f1be7ab7b3f83b75fe9a009549bc28dcf033c8
```
