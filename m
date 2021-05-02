From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeltachat: init at 1.54.0
Date: Sun, 02 May 2021 15:06:27 +0000
Message-ID: <121151.c830823482@nixpkgs.nixlore.dev>
In-Reply-To: <121151@nixpkgs.nixlore.dev>
References: <121151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121151#issuecomment-830823482
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dotlambda I have just fixed vendoring on the `master` branch: [deltachat/deltachat-core-rust#2410](https://github.com/deltachat/deltachat-core-rust/pull/2410)
> 
> Could you try commit [deltachat/deltachat-core-rust@8e9d8ae](https://github.com/deltachat/deltachat-core-rust/commit/8e9d8ae1ec3e99f829b5a05ce002b23ae3518d16) without any patches?

Nice, it works perfectly:
```
Dynamic section at offset 0xdda4b8 contains 36 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libssl.so.1.1]
 0x0000000000000001 (NEEDED)             Shared library: [libcrypto.so.1.1]
 0x0000000000000001 (NEEDED)             Shared library: [libsqlite3.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libpthread.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libdl.so.2]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [ld-linux-x86-64.so.2]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/5bg9dy337rp8r1mcc4cdrjwhw1kwmppj-openssl-1.1.1k/lib:/nix/store/dbxrckq9l6lr1s53db6kn4f2rajj766s-sqlite-3.35.2/lib:/nix/store/v8q6nxyppy1myi3rxni2080bv8s9jxiy-glibc-2.32-40/lib]
```
Thank you so much for looking into this!

> If this works, I think it's easier to wait until the next release, it will be made after [deltachat/deltachat-core-rust#2384](https://github.com/deltachat/deltachat-core-rust/pull/2384) is merged.

That's what I'll do.
