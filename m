From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] m4: build offline documentation
Date: Fri, 17 Jun 2022 23:36:24 +0000
Message-ID: <172225.c1159303814@nixpkgs.nixlore.dev>
In-Reply-To: <172225@nixpkgs.nixlore.dev>
References: <172225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172225#issuecomment-1159303814
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, aarch64 is now good. darwin is still a problem, in seemingly unrelated packages:
```
configure: error: in `/private/tmp/nix-build-c-ares-1.18.1.drv-0/c-ares-1.18.1':
configure: error: C compiler cannot create executables
See `config.log' for more details
error: builder for '/nix/store/4p6mirby4qw5i0km0qgjxv89g3fgj1jl-c-ares-1.18.1.drv' failed with exit code 77;
       last 10 log lines:
       > checking for egrep... /nix/store/311v9jk7ylfrrffmi10ah6jcw035marh-bootstrap-stage0-clang/bin/grep -E
       > checking whether to build with code coverage support... no
       > checking build system type... x86_64-apple-darwin21.4.0
       > checking host system type... x86_64-apple-darwin21.4.0
       > checking for a BSD-compatible install... /nix/store/311v9jk7ylfrrffmi10ah6jcw035marh-bootstrap-stage0-clang/bin/install -c
       > checking for gcc... clang
       > checking whether the C compiler works... no
       > configure: error: in `/private/tmp/nix-build-c-ares-1.18.1.drv-0/c-ares-1.18.1':
       > configure: error: C compiler cannot create executables
       > See `config.log' for more details
```

Researching further.
