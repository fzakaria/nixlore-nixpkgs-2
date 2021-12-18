From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: add package tests
Date: Sat, 18 Dec 2021 21:57:51 +0000
Message-ID: <151237.c997290361@nixpkgs.nixlore.dev>
In-Reply-To: <151237@nixpkgs.nixlore.dev>
References: <151237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151237#issuecomment-997290361
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin tests seem to fail, not sure why

```
building '/nix/store/1r5vpkq1ci1gpig0fnf16vm5ykrx4qqi-idris2-use-contrib.drv'...
./build/exec/packageTest: line 7: zsh: command not found
builder for '/nix/store/iy5g7nxq4p9jmayb4lyz4x0zv3fvngb6-idris2-hello-world.drv' failed with exit code 127
./build/exec/packageTest: line 7: zsh: command not found
builder for '/nix/store/1r5vpkq1ci1gpig0fnf16vm5ykrx4qqi-idris2-use-contrib.drv' failed with exit code 127
```

Anyone with access to darwin willing to dig into what could be going on?

@cherryblossom000 maybe?
