From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: 7.2.2 -> 7.3.0
Date: Fri, 10 Feb 2023 08:59:49 +0000
Message-ID: <214025.c1425446072@nixpkgs.nixlore.dev>
In-Reply-To: <214025@nixpkgs.nixlore.dev>
References: <214025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214025#issuecomment-1425446072
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-214025-to-release-22.11 origin/release-22.11
cd .worktree/backport-214025-to-release-22.11
git checkout -b backport-214025-to-release-22.11
ancref=$(git merge-base 4d7c2644dbac9cf8282c0afe68fca8f0f3e7b2db e181a553508f220eea3184636798d702b92b69d2)
git cherry-pick -x $ancref..e181a553508f220eea3184636798d702b92b69d2
```
