From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 91.0.3 -> 91.1.0 [High security fixes]
Date: Fri, 10 Sep 2021 15:41:33 +0000
Message-ID: <137175.c917001084@nixpkgs.nixlore.dev>
In-Reply-To: <137175@nixpkgs.nixlore.dev>
References: <137175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137175#issuecomment-917001084
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-137175-to-release-21.05 origin/release-21.05
cd .worktree/backport-137175-to-release-21.05
git checkout -b backport-137175-to-release-21.05
ancref=$(git merge-base 3e788570514ec7098f2e7fd00edc673fc89b3a21 ec5329444628b395817298a52192ebaaff88d40a)
git cherry-pick -x $ancref..ec5329444628b395817298a52192ebaaff88d40a
```
