From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsMusl.pkgsStatic.bash
Date: Thu, 15 Jun 2023 21:51:10 +0000
Message-ID: <210251.c1593765878@nixpkgs.nixlore.dev>
In-Reply-To: <210251@nixpkgs.nixlore.dev>
References: <210251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210251#issuecomment-1593765878
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
configure:4383: checking whether the C compiler works
configure:4405: x86_64-unknown-linux-musl-gcc    conftest.c  >&5
/nix/store/3jnzk6y7zpiv924g22g0yfmlwidjd2w2-binutils-2.40/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/3jnzk6y7zpiv924g22g0yfmlwidjd2w2-binutils-2.40/bin/ld: cannot find crti.o: No such file or directory
/nix/store/3jnzk6y7zpiv924g22g0yfmlwidjd2w2-binutils-2.40/bin/ld: cannot find -lgcc_s: No such file or directory
/nix/store/3jnzk6y7zpiv924g22g0yfmlwidjd2w2-binutils-2.40/bin/ld: cannot find -lgcc_s: No such file or directory
/nix/store/3jnzk6y7zpiv924g22g0yfmlwidjd2w2-binutils-2.40/bin/ld: cannot find crtn.o: No such file or directory
collect2: error: ld returned 1 exit status
```
