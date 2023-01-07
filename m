From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldtk: 1.2.2 -> 1.2.3
Date: Sat, 07 Jan 2023 15:49:34 +0000
Message-ID: <209356.c1374522226@nixpkgs.nixlore.dev>
In-Reply-To: <209356@nixpkgs.nixlore.dev>
References: <209356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209356#issuecomment-1374522226
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-209356-to-release-22.11 origin/release-22.11
cd .worktree/backport-209356-to-release-22.11
git checkout -b backport-209356-to-release-22.11
ancref=$(git merge-base c7e842df16f9069700e4a466017e4ad740bef347 803489ef098276d0c190fbfbe013acedfa716d7a)
git cherry-pick -x $ancref..803489ef098276d0c190fbfbe013acedfa716d7a
```
