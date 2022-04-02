From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Sat, 02 Apr 2022 10:04:58 +0000
Message-ID: <166537.c1086606902@nixpkgs.nixlore.dev>
In-Reply-To: <166537@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#issuecomment-1086606902
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada at some point, we should also check that this builds on `aarch64-linux` because if I run it through my remote docker builder it fails during the jshell test. However, it passes the native image tests so maybe we can fix the following todo:
> https://github.com/NixOS/nixpkgs/blob/2d7d3692c125cc07954b342f84c797019c37633c/pkgs/development/compilers/graalvm/community-edition/default.nix#L60-L64
> 
> Can you test this on `aarch64-linux`?
> 

I have no access to an `aarch64-linux` machine with the exception of running this through emulation (that is very slow).

You can always use of ofborg too.

Edit: if you got this to work in your remote build I would say go on and enable the build there. You can skip the tests on jshell if necessary. I wasn't sure why it was not working and since this was only an issue in `graalvm17-ce` (that I particularly don't care since all my packages builds on `graalvm11-ce`).
