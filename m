From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: fix uname.processor for powerpc and mips64
Date: Sun, 02 Oct 2022 05:35:56 +0000
Message-ID: <189967.c1264557199@nixpkgs.nixlore.dev>
In-Reply-To: <189967@nixpkgs.nixlore.dev>
References: <189967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189967#issuecomment-1264557199
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mips64el needs an analogous fix, so I've pushed 4383fe1b772f138a09b3ce09999335fbee7269aa onto this PR instead of opening a separate one in order to avoid creating a merge conflict with myself.

Without 4383fe1b772f138a09b3ce09999335fbee7269aa, the qemu builds needed for cross-compiling to mips64el will fail.  With it, they succeed.
