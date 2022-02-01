From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: 4.15.2 -> 4.15.5
Date: Tue, 01 Feb 2022 19:04:24 +0000
Message-ID: <157729.c1027187300@nixpkgs.nixlore.dev>
In-Reply-To: <157729@nixpkgs.nixlore.dev>
References: <157729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157729#issuecomment-1027187300
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-157729-to-release-21.11 origin/release-21.11
cd .worktree/backport-157729-to-release-21.11
git checkout -b backport-157729-to-release-21.11
ancref=$(git merge-base 1705882eb6d2c716e6ce500f32e92b0055d3a5c2 d4aac5cd60c14f9ed1dd97c2138cbcd56fe24dd8)
git cherry-pick -x $ancref..d4aac5cd60c14f9ed1dd97c2138cbcd56fe24dd8
```
