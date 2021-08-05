From: "jpraczyk" <jpraczyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: binaries produced by writeHaskell are killed on startup
Date: Thu, 05 Aug 2021 18:13:41 +0000
Message-ID: <132660.c893677350@nixpkgs.nixlore.dev>
In-Reply-To: <132660@nixpkgs.nixlore.dev>
References: <132660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132660#issuecomment-893677350
X-GitHub-Login: jpraczyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following error message when running tests.writers.simple.haskell

```
taskgated	MacOS error: -67062
taskgated	cannot open file at line 44595 of [02c344acea]
taskgated	os_unix.c:44595: (2) open(/var/db/DetachedSignatures) - No such file or directory
```
Which means
```
❯ security error -67062                                                                                                                                                                                       
Error: 0xFFFEFA0A -67062 code object is not signed at all
```

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
```
