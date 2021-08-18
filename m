From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: patch CVE-2021-33815 and CVE-2021-38114
Date: Wed, 18 Aug 2021 22:13:09 +0000
Message-ID: <134274.c901464042@nixpkgs.nixlore.dev>
In-Reply-To: <134274@nixpkgs.nixlore.dev>
References: <134274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134274#issuecomment-901464042
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-134274-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-134274-to-staging-21.05
git checkout -b backport-134274-to-staging-21.05
ancref=$(git merge-base b02a72476fe4f2f2b7c6c9285b772e4a827209f4 a83f82576b578531eb2894e0d7b279b59af23cd6)
git cherry-pick -x $ancref..a83f82576b578531eb2894e0d7b279b59af23cd6
```
