From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-notes: fix link formatting
Date: Wed, 30 Nov 2022 18:38:19 +0000
Message-ID: <203781.c1332580349@nixpkgs.nixlore.dev>
In-Reply-To: <203781@nixpkgs.nixlore.dev>
References: <203781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203781#issuecomment-1332580349
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-203781-to-release-22.11 origin/release-22.11
cd .worktree/backport-203781-to-release-22.11
git checkout -b backport-203781-to-release-22.11
ancref=$(git merge-base ce698e3f0b0c6c8a08c30f07984337bf325c4bd1 29450f5d80c775d7f8b7a41b8f3e5edda5c97c18)
git cherry-pick -x $ancref..29450f5d80c775d7f8b7a41b8f3e5edda5c97c18
```
