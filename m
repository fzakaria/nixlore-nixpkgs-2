From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang: fix crosscompilation for 16.x
Date: Mon, 21 Aug 2023 16:54:00 +0000
Message-ID: <238597.c1686689813@nixpkgs.nixlore.dev>
In-Reply-To: <238597@nixpkgs.nixlore.dev>
References: <238597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238597#issuecomment-1686689813
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like `pkgsStatic.llvmPackages_15.clang-unwrapped` is still broken with trouble executing `clang-tblgen`. Seems it also doesn't work for 15, will need some investigation. It definitely used to work for `llvmPackages_11`.

https://github.com/NixOS/nixpkgs/pull/226551/files#r1300386564
