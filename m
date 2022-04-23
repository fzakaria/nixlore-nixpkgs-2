From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lvm2: fix static compilation; mesa: disable withValgrind if valgrind-light is marked as broken
Date: Sat, 23 Apr 2022 13:21:03 +0000
Message-ID: <169343.c1107471159@nixpkgs.nixlore.dev>
In-Reply-To: <169343@nixpkgs.nixlore.dev>
References: <169343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169343#issuecomment-1107471159
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it would be easier to just disable the `fix-blkdeactivate.patch` during cross-compilation? I am still trying to understand why this patch fails to apply in this specific case.

Huh... It seems we have different versions of lvm2 for when using musl and when not. I think this is why the patch fails.
