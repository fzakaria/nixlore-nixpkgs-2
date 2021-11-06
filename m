From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-bin: 2.1.48 -> 2.1.49
Date: Sat, 06 Nov 2021 13:22:37 +0000
Message-ID: <144096.c962451256@nixpkgs.nixlore.dev>
In-Reply-To: <144096@nixpkgs.nixlore.dev>
References: <144096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144096#issuecomment-962451256
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-144096-to-release-21.05 origin/release-21.05
cd .worktree/backport-144096-to-release-21.05
git checkout -b backport-144096-to-release-21.05
ancref=$(git merge-base 6d7a5212c5c2cb8a873477927078ed53a028307b fcd2ff57279e73d94006081c12438aa2dddf128f)
git cherry-pick -x $ancref..fcd2ff57279e73d94006081c12438aa2dddf128f
```
