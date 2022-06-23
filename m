From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Linux kernel updates 2022-06-23
Date: Thu, 23 Jun 2022 15:13:06 +0000
Message-ID: <178709.c1164538736@nixpkgs.nixlore.dev>
In-Reply-To: <178709@nixpkgs.nixlore.dev>
References: <178709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178709#issuecomment-1164538736
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-178709-to-release-21.11 origin/release-21.11
cd .worktree/backport-178709-to-release-21.11
git checkout -b backport-178709-to-release-21.11
ancref=$(git merge-base 7ac7b45c43f3a3cbe0682e1c65359774607a5b4f 7ff7153c2292a6fe8f8d93b2b7b7314595e70b68)
git cherry-pick -x $ancref..7ff7153c2292a6fe8f8d93b2b7b7314595e70b68
```
