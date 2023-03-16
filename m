From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: 1.4.68 -> 1.4.69
Date: Thu, 16 Mar 2023 13:11:40 +0000
Message-ID: <221420.c1471929313@nixpkgs.nixlore.dev>
In-Reply-To: <221420@nixpkgs.nixlore.dev>
References: <221420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221420#issuecomment-1471929313
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-221420-to-release-22.11 origin/release-22.11
cd .worktree/backport-221420-to-release-22.11
git checkout -b backport-221420-to-release-22.11
ancref=$(git merge-base eec97855384951087980a9596af6f69a0e0bdfa1 9f5735fa9afdf8d28646c113bc25b217b42aa3d6)
git cherry-pick -x $ancref..9f5735fa9afdf8d28646c113bc25b217b42aa3d6
```
