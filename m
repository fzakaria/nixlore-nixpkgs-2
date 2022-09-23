From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rr: enable on aarch64-linux and disable on older x86s and non-linux
Date: Fri, 23 Sep 2022 12:49:43 +0000
Message-ID: <191808.c1256169501@nixpkgs.nixlore.dev>
In-Reply-To: <191808@nixpkgs.nixlore.dev>
References: <191808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191808#issuecomment-1256169501
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rr only works on Linux, works on aarch64 as of 5.6 and requires a Nehalem or later for x86. Nehalem is x86-64.

Well … then I do not see any reasons to remove the x86 target.

This is not because the CPU can run x86-64 that people will only execute x86-64 on it. I in fact did natively compiled rr to x86 multiple times in the past in order to reproduce bugs which were specific to x86 and never reproduced on x86-64.
