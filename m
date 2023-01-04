From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.go gccgo bootstrap
Date: Wed, 04 Jan 2023 13:48:34 +0000
Message-ID: <207681.c1370951285@nixpkgs.nixlore.dev>
In-Reply-To: <207681@nixpkgs.nixlore.dev>
References: <207681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207681#issuecomment-1370951285
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR, `pkgsMusl.go_1_20`, `pkgsMusl.go_1_19`, `pkgsMusl.go_1_18`, builds fine for me.

But `ldd ./result/bin/go`, returns:
> ./result/bin/go: error while loading shared libraries: /nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/libc.so: invalid ELF header

Is it expected?
