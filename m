From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lvm2: fix static compilation; mesa: disable withValgrind if valgrind-light is marked as broken
Date: Sat, 23 Apr 2022 13:49:17 +0000
Message-ID: <169343.c1107475143@nixpkgs.nixlore.dev>
In-Reply-To: <169343@nixpkgs.nixlore.dev>
References: <169343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169343#issuecomment-1107475143
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, let me just move this patch to apply only on 2.03. This is not ideal, but at least will allow lvm2 and util-linux to compile in pkgCross, and I am not sure if this script is that useful in those cases.

Done. This is not sufficient to get a successfully compiled util-linux on static, but it got further. I think this is as most investigation I want to do with this package, since I am not really interested on getting it to work (the thing that I am trying to build static doesn't really use it as deps).

@ofborg build pkgsStatic.util-linux
