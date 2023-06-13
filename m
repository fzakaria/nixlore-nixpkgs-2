From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add grafanaPlugins.grafana-clickhouse-datasource
Date: Tue, 13 Jun 2023 17:46:30 +0000
Message-ID: <234347.c1589766014@nixpkgs.nixlore.dev>
In-Reply-To: <234347@nixpkgs.nixlore.dev>
References: <234347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234347#issuecomment-1589766014
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-234347-to-release-23.05 origin/release-23.05
cd .worktree/backport-234347-to-release-23.05
git checkout -b backport-234347-to-release-23.05
ancref=$(git merge-base af21812289d1d37ad3811782e16ff035ccdf0c74 d70db883e55c01a6a28ae97bd4555335b2e48c1d)
git cherry-pick -x $ancref..d70db883e55c01a6a28ae97bd4555335b2e48c1d
```
