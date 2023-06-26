From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_4: init at 6.4
Date: Mon, 26 Jun 2023 20:25:36 +0000
Message-ID: <239944.c1608194836@nixpkgs.nixlore.dev>
In-Reply-To: <239944@nixpkgs.nixlore.dev>
References: <239944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239944#issuecomment-1608194836
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-239944-to-release-22.11 origin/release-22.11
cd .worktree/backport-239944-to-release-22.11
git checkout -b backport-239944-to-release-22.11
ancref=$(git merge-base e326fd20273321a8c7f0a9103a9c02a745de3a17 07f4d077d7a5057c19857ccd957445096f978d34)
git cherry-pick -x $ancref..07f4d077d7a5057c19857ccd957445096f978d34
```
