From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: hack to make ofborg maintainer pings work again
Date: Fri, 10 Mar 2023 12:42:22 +0000
Message-ID: <219821.c1463751002@nixpkgs.nixlore.dev>
In-Reply-To: <219821@nixpkgs.nixlore.dev>
References: <219821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219821#issuecomment-1463751002
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-219821-to-release-22.11 origin/release-22.11
cd .worktree/backport-219821-to-release-22.11
git checkout -b backport-219821-to-release-22.11
ancref=$(git merge-base bebc55113c2b68611ddebc7236779a1635ece703 ad9206529272709d983822f7661bcc8b2ab343c8)
git cherry-pick -x $ancref..ad9206529272709d983822f7661bcc8b2ab343c8
```
