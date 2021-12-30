From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.10.11 -> 1.10.14
Date: Thu, 30 Dec 2021 18:03:51 +0000
Message-ID: <152712.c1003130294@nixpkgs.nixlore.dev>
In-Reply-To: <152712@nixpkgs.nixlore.dev>
References: <152712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152712#issuecomment-1003130294
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-152712-to-release-21.11 origin/release-21.11
cd .worktree/backport-152712-to-release-21.11
git checkout -b backport-152712-to-release-21.11
ancref=$(git merge-base fff7343400e5809c363af308f046ff5738334a49 d8f9584dd54b69bb1250f437b2586949d456ed63)
git cherry-pick -x $ancref..d8f9584dd54b69bb1250f437b2586949d456ed63
```
