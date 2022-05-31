From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.twisted: fix darwin
Date: Tue, 31 May 2022 19:45:55 +0000
Message-ID: <175519.c1142575965@nixpkgs.nixlore.dev>
In-Reply-To: <175519@nixpkgs.nixlore.dev>
References: <175519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175519#issuecomment-1142575965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the fix should be rebased directly at `staging-next` (needs removing commits).

Done via ``git rebase --onto=$(git merge-base upstream/staging-next upstream/staging) HEAD~1``
