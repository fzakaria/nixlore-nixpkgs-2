From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smartctl-exporter: fix typo in rawio capab
Date: Sun, 30 Jan 2022 15:18:29 +0000
Message-ID: <157347.c1025165236@nixpkgs.nixlore.dev>
In-Reply-To: <157347@nixpkgs.nixlore.dev>
References: <157347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157347#issuecomment-1025165236
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-157347-to-release-21.11 origin/release-21.11
cd .worktree/backport-157347-to-release-21.11
git checkout -b backport-157347-to-release-21.11
ancref=$(git merge-base 6f391d8b567f62c1ba29a7c61267022fad00e50b 9d8a23f66e4742969483efdea17b5fb9c0182269)
git cherry-pick -x $ancref..9d8a23f66e4742969483efdea17b5fb9c0182269
```
