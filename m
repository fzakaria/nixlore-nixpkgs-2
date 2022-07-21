From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Thu, 21 Jul 2022 19:14:03 +0000
Message-ID: <181943.c1191842478@nixpkgs.nixlore.dev>
In-Reply-To: <181943@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#issuecomment-1191842478
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Should this be changed
> > https://github.com/NixOS/nixpkgs/blob/d4ca6ff3f4250e322da1f4397bea6d1567725b9e/pkgs/development/compilers/gcc/builder.sh#L183-L188
> 
> This PR applies `--with-build-sysroot=/` to the case of `lib.optionals (!(crossMingw && crossStageStatic)) [`. The snippet you mention uses `test -n "$crossMingw" -a -n "$crossStageStatic"; then`. I think it should be left as is.

i didn't notice the conditional oops
