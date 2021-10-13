From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boehmgc: 8.0.4 -> 8.0.6
Date: Wed, 13 Oct 2021 10:07:56 +0000
Message-ID: <140800.c942139312@nixpkgs.nixlore.dev>
In-Reply-To: <140800@nixpkgs.nixlore.dev>
References: <140800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140800#issuecomment-942139312
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some checks haven't completed.

Seems like x86_64-darwin is lagging behind, needing to build a whole toolchain. It built fine when rebased on `nixpkgs-unstable`, which waits for a number of darwin packages. aarch64-linux builds fine as is.

> Do I need to fix anything?

No, lgtm.
