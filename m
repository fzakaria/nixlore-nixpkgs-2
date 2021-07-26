From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-mysqld-exporter: add version info
Date: Mon, 26 Jul 2021 21:11:27 +0000
Message-ID: <131573.c887029737@nixpkgs.nixlore.dev>
In-Reply-To: <131573@nixpkgs.nixlore.dev>
References: <131573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131573#issuecomment-887029737
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-131573-to-release-21.05 origin/release-21.05
cd .worktree/backport-131573-to-release-21.05
git checkout -b backport-131573-to-release-21.05
ancref=$(git merge-base f3d84d759534ab49d07bde1329239833c497500f dadbcdfa3e3984c8872954bb96601a90377cbb86)
git cherry-pick -x $ancref..dadbcdfa3e3984c8872954bb96601a90377cbb86
```
