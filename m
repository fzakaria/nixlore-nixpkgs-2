From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: pass pname and version as is
Date: Tue, 22 Jun 2021 08:15:54 +0000
Message-ID: <127658.c865701626@nixpkgs.nixlore.dev>
In-Reply-To: <127658@nixpkgs.nixlore.dev>
References: <127658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127658#issuecomment-865701626
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-instantiate -A pkgsStatic.haskellPackages.hello -A pkgsCross.aarch64-multiplatform.haskellPackages.hello
/nix/store/0nvxybp8av7gczd939hp8bh71x5f0vv2-hello-static-x86_64-unknown-linux-musl-1.0.0.2.drv
/nix/store/kj6cph9qwxigf446q5r8pcrrf1yrwscv-hello-aarch64-unknown-linux-gnu-1.0.0.2.drv
```

On master:

```
/nix/store/3dwhlcqi3qaczzs9q9vf23c9y10wps8y-hello-1.0.0.2-x86_64-unknown-linux-musl.drv
/nix/store/ff7g49qiyrc84ni7zsfjx903rbj0s781-hello-1.0.0.2-aarch64-unknown-linux-gnu.drv
```
