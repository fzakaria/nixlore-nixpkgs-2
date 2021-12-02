From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsos: init at 0.7.19
Date: Thu, 02 Dec 2021 22:52:26 +0000
Message-ID: <147771.c985066067@nixpkgs.nixlore.dev>
In-Reply-To: <147771@nixpkgs.nixlore.dev>
References: <147771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147771#issuecomment-985066067
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-147771-to-release-21.05 origin/release-21.05
cd .worktree/backport-147771-to-release-21.05
git checkout -b backport-147771-to-release-21.05
ancref=$(git merge-base 80c7745b4e8fae6e533475208fe947b0bcae3cdf 18bab16610d79366aa635e763e480a0de1a458c0)
git cherry-pick -x $ancref..18bab16610d79366aa635e763e480a0de1a458c0
```
