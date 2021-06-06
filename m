From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: 0.9.1 -> 0.9.4
Date: Sun, 06 Jun 2021 16:26:34 +0000
Message-ID: <125653.c855424738@nixpkgs.nixlore.dev>
In-Reply-To: <125653@nixpkgs.nixlore.dev>
References: <125653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125653#issuecomment-855424738
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have access to my aarch64 machine atm, if someone could get me some logs that'd be great 😅

The logs are in the link in the nixpkgs-review comment: https://gist.github.com/r-rmcgibbo/c4abb4cd1293fe0dea89524895c4aefb

```
Executing cargoBuildHook
++ env CC_aarch64-unknown-linux-gnu=/nix/store/vqrgfhnzspbhraalbmwfj6z6zn58d1vw-gcc-wrapper-9.3.0/bin/cc CXX_aarch64-unknown-linux-gnu=/nix/store/vqrgfhnzspbhraalbmwfj6z6zn58d1vw-gcc-wrapper-9.3.0/bin/c++ CC_aarch64-unknown-linux-gnu=/nix/store/vqrgfhnzspbhraalbmwfj6z6zn58d1vw-gcc-wrapper-9.3.0/bin/cc CXX_aarch64-unknown-linux-gnu=/nix/store/vqrgfhnzspbhraalbmwfj6z6zn58d1vw-gcc-wrapper-9.3.0/bin/c++ cargo build -j 2 --target aarch64-unknown-linux-gnu --frozen --release
   Compiling libc v0.2.95
   Compiling cfg-if v1.0.0
   Compiling proc-macro2 v1.0.27
error: linker `aarch64-linux-gnu-gcc` not found
  |
  = note: No such file or directory (os error 2)

error: aborting due to previous error

error: could not compile `libc`

To learn more, run the command again with --verbose.
warning: build failed, waiting for other jobs to finish...
error: linker `aarch64-linux-gnu-gcc` not found
  |
  = note: No such file or directory (os error 2)

error: aborting due to previous error

error: build failed
```
