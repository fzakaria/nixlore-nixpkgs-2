From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: fix build on Darwin
Date: Fri, 14 Aug 2020 21:08:05 +0000
Message-ID: <95364.c674272800@nixpkgs.nixlore.dev>
In-Reply-To: <95364@nixpkgs.nixlore.dev>
References: <95364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95364#issuecomment-674272800
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Damn, ofborg detected this as a no changed output for Linux, yet it still failed to compile!
> 
> ```
> [100%] Building C object src/nvim/CMakeFiles/nvim.dir/xdiff/xhistogram.c.o
> [100%] Building C object src/nvim/CMakeFiles/nvim.dir/xdiff/xprepare.c.o
> make[2]: *** No rule to make target '/nix/store/5dvf6r6qm5rx5ng02gfcm79fjbrg1ph0-luajit-2.1.0-2020-08-05-luv-1.30.0-0/lib/lua/5.1/luv.so', needed by 'bin/nvim'.  Stop.
> make[2]: *** Waiting for unfinished jobs....
> ```
> 
> > trailing -0 must be stripped, which I'm currently doing with
> 
> I can't think of a better way to do it, well done.

I'm on it - will have a fix up shortly
