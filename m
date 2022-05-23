From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: use PHP 8 avoiding broken 2FA app
Date: Mon, 23 May 2022 20:21:22 +0000
Message-ID: <174145.c1135102145@nixpkgs.nixlore.dev>
In-Reply-To: <174145@nixpkgs.nixlore.dev>
References: <174145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174145#issuecomment-1135102145
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-174145-to-release-21.11 origin/release-21.11
cd .worktree/backport-174145-to-release-21.11
git checkout -b backport-174145-to-release-21.11
ancref=$(git merge-base d9c647d7d8b3c1989c28cbefdfca6680f820bd23 f3f0b60006cc992856061a16d9dc5bcf4ab20cfa)
git cherry-pick -x $ancref..f3f0b60006cc992856061a16d9dc5bcf4ab20cfa
```
