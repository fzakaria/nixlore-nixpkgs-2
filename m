From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 7.8.4 -> 7.8.5
Date: Wed, 24 May 2023 12:19:35 +0000
Message-ID: <233497.c1561020500@nixpkgs.nixlore.dev>
In-Reply-To: <233497@nixpkgs.nixlore.dev>
References: <233497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233497#issuecomment-1561020500
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-233497-to-release-22.11 origin/release-22.11
cd .worktree/backport-233497-to-release-22.11
git checkout -b backport-233497-to-release-22.11
ancref=$(git merge-base e0a0a0281329c1fc913d80bf4dc8aaf042173df7 5be79791019d5b76d94be4bf10ad55b80a5d4448)
git cherry-pick -x $ancref..5be79791019d5b76d94be4bf10ad55b80a5d4448
```
