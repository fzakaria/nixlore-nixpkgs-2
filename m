From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs: Bump patch version
Date: Fri, 25 Mar 2022 19:32:36 +0000
Message-ID: <165763.c1079371432@nixpkgs.nixlore.dev>
In-Reply-To: <165763@nixpkgs.nixlore.dev>
References: <165763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165763#issuecomment-1079371432
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-165763-to-release-21.11 origin/release-21.11
cd .worktree/backport-165763-to-release-21.11
git checkout -b backport-165763-to-release-21.11
ancref=$(git merge-base f76dd8bd24b3e3017980afa63fa07f9162f681d7 d2784592945822ef3f469fb92af066c1d38bf4fd)
git cherry-pick -x $ancref..d2784592945822ef3f469fb92af066c1d38bf4fd
```
