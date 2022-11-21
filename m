From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Mon, 21 Nov 2022 02:43:18 +0000
Message-ID: <200977.r1187480448@nixpkgs.nixlore.dev>
In-Reply-To: <200977@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#pullrequestreview-1187480448
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm a little unhappy with the `LIBCLANG_PATH` thing; I don't really understand why this package is so picky about using clang and having this lib in this particular environment variable. But it's probably not worth blocking this PR over given that it's probably due to the package's excessively wonky build system.

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
