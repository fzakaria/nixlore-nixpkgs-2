From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-whatsapp: 0.2.3 -> 0.2.4
Date: Thu, 17 Feb 2022 16:40:46 +0000
Message-ID: <160311.c1043166977@nixpkgs.nixlore.dev>
In-Reply-To: <160311@nixpkgs.nixlore.dev>
References: <160311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160311#issuecomment-1043166977
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-160311-to-release-21.11 origin/release-21.11
cd .worktree/backport-160311-to-release-21.11
git checkout -b backport-160311-to-release-21.11
ancref=$(git merge-base b480ae19aace772edb26926096770dfe745b19bc d9c6b1fc1f76239315203ae4eb463d51802ddc7c)
git cherry-pick -x $ancref..d9c6b1fc1f76239315203ae4eb463d51802ddc7c
```
