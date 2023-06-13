From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: 141.2 -> 142
Date: Tue, 13 Jun 2023 17:34:43 +0000
Message-ID: <218173.c1589745687@nixpkgs.nixlore.dev>
In-Reply-To: <218173@nixpkgs.nixlore.dev>
References: <218173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218173#issuecomment-1589745687
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-218173-to-release-22.11 origin/release-22.11
cd .worktree/backport-218173-to-release-22.11
git checkout -b backport-218173-to-release-22.11
ancref=$(git merge-base 02cd0a5dfcb99b162791bade2d2888c8187a6a92 27684f8832048988eecdced28f3879db396a9b7e)
git cherry-pick -x $ancref..27684f8832048988eecdced28f3879db396a9b7e
```
