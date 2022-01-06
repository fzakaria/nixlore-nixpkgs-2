From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-fresh: 7.2.4.1 -> 7.2.5.2
Date: Thu, 06 Jan 2022 20:04:05 +0000
Message-ID: <153756.c1006897024@nixpkgs.nixlore.dev>
In-Reply-To: <153756@nixpkgs.nixlore.dev>
References: <153756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153756#issuecomment-1006897024
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-153756-to-release-21.11 origin/release-21.11
cd .worktree/backport-153756-to-release-21.11
git checkout -b backport-153756-to-release-21.11
ancref=$(git merge-base 7a022212c83000b4d56d93df4cd5610caa74e4b9 14927bdce643e9b2ebb153b9413d301622c37cd5)
git cherry-pick -x $ancref..14927bdce643e9b2ebb153b9413d301622c37cd5
```
