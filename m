From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reference on `xgcc-*-libgcc` package
Date: Mon, 24 Apr 2023 20:54:03 +0000
Message-ID: <227981.c1520811230@nixpkgs.nixlore.dev>
In-Reply-To: <227981@nixpkgs.nixlore.dev>
References: <227981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227981#issuecomment-1520811230
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any way I can get a reference on `xgcc-*-libgcc` to add the package to `BindReadOnlyPaths=`?

I don't use systemd or NixOS, so maybe this makes no sense, but can't you just use `stdenv.cc.cc.libgcc or null`?
