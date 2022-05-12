From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: 2.3.18 -> 2.3.19
Date: Thu, 12 May 2022 10:17:28 +0000
Message-ID: <172306.c1124816198@nixpkgs.nixlore.dev>
In-Reply-To: <172306@nixpkgs.nixlore.dev>
References: <172306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172306#issuecomment-1124816198
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-172306-to-release-21.11 origin/release-21.11
cd .worktree/backport-172306-to-release-21.11
git checkout -b backport-172306-to-release-21.11
ancref=$(git merge-base f419dc5763c2b3c5580e396dea065b6d8b58ee27 20020f7c111c168f7a160e1454fc5ea3bf35486b)
git cherry-pick -x $ancref..20020f7c111c168f7a160e1454fc5ea3bf35486b
```
