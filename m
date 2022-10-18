From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-49 -> 7.1.0-51
Date: Tue, 18 Oct 2022 14:46:38 +0000
Message-ID: <196596.c1282514535@nixpkgs.nixlore.dev>
In-Reply-To: <196596@nixpkgs.nixlore.dev>
References: <196596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196596#issuecomment-1282514535
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-196596-to-release-22.05 origin/release-22.05
cd .worktree/backport-196596-to-release-22.05
git checkout -b backport-196596-to-release-22.05
ancref=$(git merge-base 3eadda2cf8cfbdc86e9f44fc145ea5cd23653e8f 4d9e748454dbe09367def8a5ae02636d5059e063)
git cherry-pick -x $ancref..4d9e748454dbe09367def8a5ae02636d5059e063
```
