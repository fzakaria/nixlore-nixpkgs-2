From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 1.11.3 -> 1.11.4 -> 1.11.5
Date: Fri, 02 Jul 2021 16:54:35 +0000
Message-ID: <128945.c873132570@nixpkgs.nixlore.dev>
In-Reply-To: <128945@nixpkgs.nixlore.dev>
References: <128945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128945#issuecomment-873132570
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me with the following error:
```
deno>    Compiling swc_ecma_transforms_react v0.25.0
deno> error[E0658]: or-patterns syntax is experimental
deno>     --> /build/deno-1.11.4-vendor.tar.gz/swc_ecma_transforms_optimization/src/simplify/expr/mod.rs:1347:34
deno>      |
deno> 1347 | ...                   Some(Expr::Lit(..) | Expr::Ident(..)) => {}
deno>      |                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
deno>      |
deno>      = note: see issue #54883 <https://github.com/rust-lang/rust/issues/54883> for more information
deno>    Compiling swc_ecma_transforms_proposal v0.24.0
deno> error: aborting due to previous error
deno> For more information about this error, try `rustc --explain E0658`.
deno> error: could not compile `swc_ecma_transforms_optimization`
deno> To learn more, run the command again with --verbose.
deno> warning: build failed, waiting for other jobs to finish...
deno> error: build failed
error: build of '/nix/store/gnysslf3nqpcs8gcf0dwzbicclia7srl-deno-1.11.4.drv' on 'ssh-ng://builder-ng' failed: error: builder for '/nix/store/gnysslf3nqpcs8gcf0dwzbicclia7srl-deno-1.11.4.drv' failed with exit code 101
error: builder for '/nix/store/gnysslf3nqpcs8gcf0dwzbicclia7srl-deno-1.11.4.drv' failed with exit code 1
```
