From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cudatext:_1.169.2_=E2=86=92_1.170.5,_fix_build?=
Date: Sat, 03 Sep 2022 07:53:29 +0000
Message-ID: <189229.c1236070246@nixpkgs.nixlore.dev>
In-Reply-To: <189229@nixpkgs.nixlore.dev>
References: <189229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189229#issuecomment-1236070246
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is this a manual edit or updated via `update.sh`? Has this been reported upstream?
> 
> There is nothing to report, upstream doesn't pin exact versions of dependencies, but uses latest ones. In this case Cudatext 1.169.2 requires Emmet-Pascal 2022.08.28 and doesn't compile with 2022.01.17. I guess the reason is that 2022.08.28 tag created after 1.169.2 release, so `update.sh` not updated it.

So if `update.sh` is run again this change will be reverted?
