From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell.packages.ghcjs.ghcjs-base:_0.2.0.3_?= =?utf-8?q?=E2=86=92_0.2.1.0?=
Date: Tue, 14 Jun 2022 16:10:52 +0000
Message-ID: <177489.c1155407455@nixpkgs.nixlore.dev>
In-Reply-To: <177489@nixpkgs.nixlore.dev>
References: <177489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177489#issuecomment-1155407455
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now I thought we could just merge this and let hydra tell us what is going on. Funnily enough we don‘t have a job to build this package on hydra and we probably should.

If I remember correctly, we can't build ghcjs on hydra because the output is too big (over 3G or something?).  Maybe @dfordivam remembers the specifics?

Although I imagine we should probably just merge this PR.
