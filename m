From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cimg,gmic,gmic-qt: 3.2.1 -> 3.2.2
Date: Tue, 21 Mar 2023 16:53:24 +0000
Message-ID: <221713.c1478247740@nixpkgs.nixlore.dev>
In-Reply-To: <221713@nixpkgs.nixlore.dev>
References: <221713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221713#issuecomment-1478247740
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-221713-to-release-22.11 origin/release-22.11
cd .worktree/backport-221713-to-release-22.11
git checkout -b backport-221713-to-release-22.11
ancref=$(git merge-base 00c794a0f46ed3cc32f4700468a2e4f9ba089a90 8cb818fef2be49596223fe8c443ce4b513f776b4)
git cherry-pick -x $ancref..8cb818fef2be49596223fe8c443ce4b513f776b4
```
