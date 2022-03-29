From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix mips64 abi detection when not cross compiling
Date: Tue, 29 Mar 2022 22:24:55 +0000
Message-ID: <165746.c1082428648@nixpkgs.nixlore.dev>
In-Reply-To: <165746@nixpkgs.nixlore.dev>
References: <165746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165746#issuecomment-1082428648
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build pkgsCross.mips64el-linux-gnuabi64.openssl pkgsCross.mips64el-linux-gnuabin32.openssl

By the way, now that quite a bit of stuff in `pkgsCross.mips64el-linux-gnuabi64` is able to build (from an x86_64 host), can you tell me which `.nix` file I should add stuff to in order to instruct ofborg to build these packages regularly?  That way I will notice if it stops working, and more importantly I'll know down to a reasonably small range of commits which one caused it to stop working.

Obviously it is a separate decision whether or not to merge those additions to the `.nix` files, but right now I don't even know where to add stuff in order to submit a PR.  How ofborg knows what to do when it wakes up each morning still seems a bit mysterious to me.
