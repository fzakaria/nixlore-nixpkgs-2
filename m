From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Tue, 31 Oct 2023 20:52:00 +0000
Message-ID: <258614.c1788018224@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1788018224
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pwaller Thanks for the commands.

Sorry-  there was a bug in my command which mislead me and had the wrong output. `git rev-parse ':/foo'` finds the youngest commit whose text 'foo' reachable from *any ref*. I had such a commit in a strange state on another branch, hence the strange output, so I was mislead about the contents of the init commit. I now see that actually the commit you're asking for (a copy of `llvm/git` to `llvm/17` is missing).
