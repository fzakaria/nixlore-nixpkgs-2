From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clightning: add darwin support
Date: Tue, 01 Mar 2022 17:33:57 +0000
Message-ID: <162395.c1055686091@nixpkgs.nixlore.dev>
In-Reply-To: <162395@nixpkgs.nixlore.dev>
References: <162395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162395#issuecomment-1055686091
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds on aarch64-darwin but running any of the binaries results in a segfault

```
$ ./result/bin/lightning-cli 
[1]    63881 killed     ./result/bin/lightning-cli

$ ./result/bin/lightning-hsmtool 
[1]    63941 killed     ./result/bin/lightning-hsmtool

$ ./result/bin/lightningd 
[1]    64001 killed     ./result/bin/lightningd
```
