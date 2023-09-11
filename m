From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing: 6.5-rc7 -> 6.6-rc1
Date: Mon, 11 Sep 2023 12:43:21 +0000
Message-ID: <254551.c1713803602@nixpkgs.nixlore.dev>
In-Reply-To: <254551@nixpkgs.nixlore.dev>
References: <254551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254551#issuecomment-1713803602
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing log output with `NIX_DEBUG=6`:
```console

linux>   DEPMOD  /nix/store/mf0yr135ciw9klbbhrpzjz7qvdij9z20-linux-6.6-rc1/lib/modules/6.6.0-rc1
linux> ++++ unlink /nix/store/mf0yr135ciw9klbbhrpzjz7qvdij9z20-linux-6.6-rc1/lib/modules/6.6.0-rc1/build
linux> ++++ unlink /nix/store/mf0yr135ciw9klbbhrpzjz7qvdij9z20-linux-6.6-rc1/lib/modules/6.6.0-rc1/source
linux> unlink: cannot unlink '/nix/store/mf0yr135ciw9klbbhrpzjz7qvdij9z20-linux-6.6-rc1/lib/modules/6.6.0-rc1/source': No such file or directory
linux> /nix/store/7cni7ndy2pm18ysl5znq6znb30sxp156-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
linux> + exitHandler
linux> + exitCode=1
```
