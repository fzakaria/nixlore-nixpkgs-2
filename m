From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo-geth: 2020.12.02 -> 2021.01.01
Date: Fri, 15 Jan 2021 15:49:37 +0000
Message-ID: <109449.c761020906@nixpkgs.nixlore.dev>
In-Reply-To: <109449@nixpkgs.nixlore.dev>
References: <109449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109449#issuecomment-761020906
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I don't understand whats going on with the build failure in your bot. This package builds fine for me locally:
```                                                                                          
$ git log -1
commit b44abca7216937cb6f7fcc11698346d3a6d9b083 (HEAD -> turbo-geth-2021.01.01, origin/turbo-geth-2021.01.01)
Author: David Terry <me@xwvvvvwx.com>
Date:   Fri Jan 15 15:00:21 2021 +0100

    turbo-geth: 2020.12.02 -> 2021.01.01

$ nix-build -A turbo-geth
/nix/store/1nmygjb164a3srvg9mj82r3m1m19awnj-turbo-geth-2021.01.01

$ ./result/bin/tg --version
tg version 2021.01.1-alpha
```
