From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: run profile applications offline
Date: Tue, 31 Aug 2021 14:08:48 +0000
Message-ID: <136128.c909273340@nixpkgs.nixlore.dev>
In-Reply-To: <136128@nixpkgs.nixlore.dev>
References: <136128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136128#issuecomment-909273340
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't appear to solve the problem. I saw the process hanging even with the offline flag.

```
(gdb) bt
#0  0x0000000000bbdf63 in runtime.futex ()
#1  0x0000000000b7c886 in runtime.futexsleep ()
#2  0x0000000002f5eed0 in runtime.m0 ()
#3  0x0000000000000080 in ?? ()
#4  0x0000000000000000 in ?? ()
```
