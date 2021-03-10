From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with maturinBuildHook during cross-compilation
Date: Wed, 10 Mar 2021 10:24:02 +0000
Message-ID: <115601.c795207961@nixpkgs.nixlore.dev>
In-Reply-To: <115601@nixpkgs.nixlore.dev>
References: <115601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115601#issuecomment-795207961
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, it also fails with x86_64 user emulation on x86_64:

```
$ ./test-x86_64 
Err(Os { code: 2, kind: NotFound, message: "No such file or directory" })
$ qemu-x86_64 ./test-x86_64 
Ok(Output { status: ExitStatus(ExitStatus(32512)), stdout: "", stderr: "" })
```
