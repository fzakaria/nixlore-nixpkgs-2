From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Silent runtime error due to not finding LLVMPolly.so
Date: Mon, 15 Jun 2020 10:38:37 +0000
Message-ID: <89954.c644049632@nixpkgs.nixlore.dev>
In-Reply-To: <89954@nixpkgs.nixlore.dev>
References: <89954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89954#issuecomment-644049632
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, what kind of errors? I just open nix-shell with `nix-shell --run /run/current-system/sw/bin/bash` (I have an alias for that because using zsh as the default shell was causing problems in the past) and do the standard routine of
```
$ mkdir build
$ cd build
$ $configureCommand
$ ninja
```
