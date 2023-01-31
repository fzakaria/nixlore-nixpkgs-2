From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.20.2688 -> 0.20.2732
Date: Tue, 31 Jan 2023 21:12:35 +0000
Message-ID: <213103.c1411077279@nixpkgs.nixlore.dev>
In-Reply-To: <213103@nixpkgs.nixlore.dev>
References: <213103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213103#issuecomment-1411077279
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-213103-to-release-22.11 origin/release-22.11
cd .worktree/backport-213103-to-release-22.11
git checkout -b backport-213103-to-release-22.11
ancref=$(git merge-base c71193894e15cace4a47a1affb8fafe9fff909c8 988cbc584971cf02c92484fcfc02f1036aab0ab6)
git cherry-pick -x $ancref..988cbc584971cf02c92484fcfc02f1036aab0ab6
```
