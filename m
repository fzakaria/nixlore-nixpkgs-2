From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miranda: init at 2.066
Date: Sat, 10 Oct 2020 12:35:57 +0000
Message-ID: <100085.c706542661@nixpkgs.nixlore.dev>
In-Reply-To: <100085@nixpkgs.nixlore.dev>
References: <100085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100085#issuecomment-706542661
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I extracted the changes into a `.patch` file, but the build fails with

```
compiling ex/stack.m
checking types in ex/stack.m
compiling ex/topsort.m
checking types in ex/topsort.m
compiling ex/treesort.m
checking types in ex/treesort.m
mkdir -p /usr/bin /usr/lib /usr/share/man/man1
cp mira /usr/bin
cp: cannot create regular file '/usr/bin/mira': Operation not permitted
make: *** [Makefile:56: install] Error 1
builder for '/nix/store/5j89w3fwmx06sgyl8vyn9iwdwy1is084-miranda-2.066.drv' failed with exit code 2
error: build of '/nix/store/5j89w3fwmx06sgyl8vyn9iwdwy1is084-miranda-2.066.drv' failed
```
