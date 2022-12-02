From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper-test: support cross compilers
Date: Fri, 02 Dec 2022 06:16:11 +0000
Message-ID: <163117.c1334810523@nixpkgs.nixlore.dev>
In-Reply-To: <163117@nixpkgs.nixlore.dev>
References: <163117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163117#issuecomment-1334810523
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that sanitizers does not work under qemu-user either.
```
cc-wrapper-test-aarch64-unknown-linux-gnu> ==265==LeakSanitizer has encountered a fatal error.
cc-wrapper-test-aarch64-unknown-linux-gnu> ==265==HINT: For debugging, try setting environment variable LSAN_OPTIONS=verbosity=1:log_threads=1
cc-wrapper-test-aarch64-unknown-linux-gnu> ==265==HINT: LeakSanitizer does not work under ptrace (strace, gdb, etc)
```
