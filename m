From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsMusl.pkgsStatic.bash
Date: Thu, 15 Jun 2023 21:56:14 +0000
Message-ID: <210251.c1593769698@nixpkgs.nixlore.dev>
In-Reply-To: <210251@nixpkgs.nixlore.dev>
References: <210251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210251#issuecomment-1593769698
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsStatic.pkgsMusl.bash`  builds

```
nix-repl> pkgsStatic.pkgsMusl.bash.drvPath
"/nix/store/lbq2mq6ca0s5as410yam05p5qbs1h4a6-bash-5.2-p15-x86_64-unknown-linux-musl.drv"

nix-repl> pkgsMusl.pkgsStatic.bash.drvPath
"/nix/store/hibnw3v9l9957pjxd9xjnm0frx5rzkl0-bash-5.2-p15-x86_64-unknown-linux-musl.drv"
```

nix-diff

`nix-diff "/nix/store/lbq2mq6ca0s5as410yam05p5qbs1h4a6-bash-5.2-p15-x86_64-unknown-linux-musl.drv" "/nix/store/hibnw3v9l9957pjxd9xjnm0frx5rzkl0-bash-5.2-p15-x86_64-unknown-linux-musl.drv"`

https://gist.github.com/Artturin/08f126dde99721aadfc8b8617be33669
