From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: 1.9.2 -> 1.9.3
Date: Mon, 25 Oct 2021 21:33:39 +0000
Message-ID: <142871.c951349932@nixpkgs.nixlore.dev>
In-Reply-To: <142871@nixpkgs.nixlore.dev>
References: <142871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142871#issuecomment-951349932
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-142871-to-release-21.05 origin/release-21.05
cd .worktree/backport-142871-to-release-21.05
git checkout -b backport-142871-to-release-21.05
ancref=$(git merge-base eb8721b1067cfd42a37f862167353f2499b48eee 3f6dfa0d981a752a1d5a5afcdcaef4f923a7055a)
git cherry-pick -x $ancref..3f6dfa0d981a752a1d5a5afcdcaef4f923a7055a
```
