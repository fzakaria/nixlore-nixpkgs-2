From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 14.8.0 -> 14.8.2
Date: Wed, 02 Mar 2022 11:38:02 +0000
Message-ID: <162416.c1056832165@nixpkgs.nixlore.dev>
In-Reply-To: <162416@nixpkgs.nixlore.dev>
References: <162416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162416#issuecomment-1056832165
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-162416-to-release-21.11 origin/release-21.11
cd .worktree/backport-162416-to-release-21.11
git checkout -b backport-162416-to-release-21.11
ancref=$(git merge-base 0a0255ddd063bc5d902fcd31c88319347c4383d4 555967c52a13feba6ceffa1fd7e2bb9afd7155d0)
git cherry-pick -x $ancref..555967c52a13feba6ceffa1fd7e2bb9afd7155d0
```
