From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgx: init at 0.4.5
Date: Wed, 10 Aug 2022 08:37:18 +0000
Message-ID: <185767.c1210347477@nixpkgs.nixlore.dev>
In-Reply-To: <185767@nixpkgs.nixlore.dev>
References: <185767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185767#issuecomment-1210347477
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 185767` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- cargo-pgx
```
       >   = note: ld: framework not found Security
       >           clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```
See the example of `cargo-release` just below this one for how to include it.
