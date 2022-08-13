From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-crev: 0.23.2 -> 0.23.3
Date: Sat, 13 Aug 2022 05:00:10 +0000
Message-ID: <186378.c1213692801@nixpkgs.nixlore.dev>
In-Reply-To: <186378@nixpkgs.nixlore.dev>
References: <186378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186378#issuecomment-1213692801
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin intel:
```
  = note: Undefined symbols for architecture x86_64:
            "_CFURLSetResourcePropertyForKey", referenced from:
                cargo_util::paths::exclude_from_backups::h686f8e319fca6409 in libcargo_util-df7bf361a4847ee8.rlib(cargo_util-df7bf361a4847ee8.cargo_util.084eba0e-cgu.3.rcgu.o)
          ld: symbol(s) not found for architecture x86_64
          clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
