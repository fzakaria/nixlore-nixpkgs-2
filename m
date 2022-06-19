From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] liblouis: apply patch for CVE-2022-26981
Date: Sun, 19 Jun 2022 19:13:10 +0000
Message-ID: <178230.c1159794963@nixpkgs.nixlore.dev>
In-Reply-To: <178230@nixpkgs.nixlore.dev>
References: <178230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178230#issuecomment-1159794963
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-178230-to-release-21.11 origin/release-21.11
cd .worktree/backport-178230-to-release-21.11
git checkout -b backport-178230-to-release-21.11
ancref=$(git merge-base 3b0a83ac96ea540a857197e5d7f933ffda909a16 a4f5b169f1e40aba9fd2eedcc6ebba3e9f90645e)
git cherry-pick -x $ancref..a4f5b169f1e40aba9fd2eedcc6ebba3e9f90645e
```
