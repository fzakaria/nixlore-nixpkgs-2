From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rekor-cli, rekor-server: 1.1.0 -> 1.1.1
Date: Thu, 04 May 2023 08:11:55 +0000
Message-ID: <229618.c1534269741@nixpkgs.nixlore.dev>
In-Reply-To: <229618@nixpkgs.nixlore.dev>
References: <229618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229618#issuecomment-1534269741
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-229618-to-release-22.11 origin/release-22.11
cd .worktree/backport-229618-to-release-22.11
git checkout -b backport-229618-to-release-22.11
ancref=$(git merge-base abc97d3572dec126eba9fec358eb2f359a944683 b82cc3973cbbbe3da26442cb46eb8a080281643a)
git cherry-pick -x $ancref..b82cc3973cbbbe3da26442cb46eb8a080281643a
```
