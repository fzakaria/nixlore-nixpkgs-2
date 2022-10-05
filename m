From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_19: 1.19.1 -> 1.19.2
Date: Wed, 05 Oct 2022 07:56:14 +0000
Message-ID: <194489.c1268081230@nixpkgs.nixlore.dev>
In-Reply-To: <194489@nixpkgs.nixlore.dev>
References: <194489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194489#issuecomment-1268081230
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-194489-to-release-22.05 origin/release-22.05
cd .worktree/backport-194489-to-release-22.05
git checkout -b backport-194489-to-release-22.05
ancref=$(git merge-base 868a6714da40500e22471d60247cef78bb416873 440c2dbff1bfacb2b816401cdeeaef5ce4fe12de)
git cherry-pick -x $ancref..440c2dbff1bfacb2b816401cdeeaef5ce4fe12de
```
