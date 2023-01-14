From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone-runner-docker: 1.8.2 -> 1.8.3
Date: Sat, 14 Jan 2023 03:07:48 +0000
Message-ID: <210599.c1382645706@nixpkgs.nixlore.dev>
In-Reply-To: <210599@nixpkgs.nixlore.dev>
References: <210599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210599#issuecomment-1382645706
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-210599-to-release-22.11 origin/release-22.11
cd .worktree/backport-210599-to-release-22.11
git checkout -b backport-210599-to-release-22.11
ancref=$(git merge-base 1306ce259551ca591773da71bf25d0c93633dd6c 8a2e0b566ff621967153b6f6ac5f16567eaad073)
git cherry-pick -x $ancref..8a2e0b566ff621967153b6f6ac5f16567eaad073
```
