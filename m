From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mips64: have mips64el chips auto-detect abi=n64
Date: Sun, 20 Mar 2022 20:44:37 +0000
Message-ID: <161159.c1073345145@nixpkgs.nixlore.dev>
In-Reply-To: <161159@nixpkgs.nixlore.dev>
References: <161159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161159#issuecomment-1073345145
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like some platforms you added don't evaluate. This problem is also present on master. I noticed this in https://github.com/nix-community/cross-toolchains.nix/pull/19 as well

```
╭─[~/git/nixpkgs]─[mips64el-detection]
╰─ % nix repl .
Welcome to Nix 2.7.0. Type :? for help.

Loading '.'...
Added 16108 variables.

nix-repl> pkgsCross.mipsisa32r6-linux-gnu
error: Unknown CPU type: mipsisa32r6
```
