From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remmina: support building on macOS
Date: Sat, 22 Jul 2023 00:14:01 +0000
Message-ID: <244258.c1646350710@nixpkgs.nixlore.dev>
In-Reply-To: <244258@nixpkgs.nixlore.dev>
References: <244258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244258#issuecomment-1646350710
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 244258` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- remmina
```sh
FAILED: src/remmina
: && /nix/store/12qf8ib757q3lvyssgrx9zvrpc525k2s-clang-wrapper-11.1.0/bin/clang -Wno-unused-parameter -Wno-unused-macros -Wno-padded -Wno->
Undefined symbols for architecture x86_64:
  "_utimensat", referenced from:
      _remmina_file_touch in remmina_file.c.o
ld: symbol(s) not found for architecture x86_64
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
