From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libX11: 1.7.0 -> 1.7.1
Date: Thu, 24 Jun 2021 10:26:34 +0000
Message-ID: <123622.c867524442@nixpkgs.nixlore.dev>
In-Reply-To: <123622@nixpkgs.nixlore.dev>
References: <123622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123622#issuecomment-867524442
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-123622-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-123622-to-staging-21.05
git checkout -b backport-123622-to-staging-21.05
ancref=$(git merge-base dadbf69b76655cddc9b80dac47626daac3ae059f fa8d1b336de1603a8babb713fdbe57f8413df617)
git cherry-pick -x $ancref..fa8d1b336de1603a8babb713fdbe57f8413df617
```
