From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mark broken modules for Linux 5.19
Date: Tue, 02 Aug 2022 07:16:53 +0000
Message-ID: <184520.c1202109782@nixpkgs.nixlore.dev>
In-Reply-To: <184520@nixpkgs.nixlore.dev>
References: <184520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184520#issuecomment-1202109782
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-184520-to-release-22.05 origin/release-22.05
cd .worktree/backport-184520-to-release-22.05
git checkout -b backport-184520-to-release-22.05
ancref=$(git merge-base 551e65e946d7261f956175845a739072dd2ac6e0 88f9866add507e4377b3caba1bd8152e62d86896)
git cherry-pick -x $ancref..88f9866add507e4377b3caba1bd8152e62d86896
```
