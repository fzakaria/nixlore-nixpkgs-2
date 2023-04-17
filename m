From: "DSeeLP" <DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook does not understand dlopen()
Date: Mon, 17 Apr 2023 19:54:28 +0000
Message-ID: <225963.c1511994844@nixpkgs.nixlore.dev>
In-Reply-To: <225963@nixpkgs.nixlore.dev>
References: <225963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225963#issuecomment-1511994844
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think cargo is also affected

  Cargo build error```
error: builder for '/nix/store/m74b129fkw72zxlkbpccgpqkaimqna8z-cargo-1.65.0-x86_64-unknown-linux-gnu.drv' failed with exit code 1;
       last 10 log lines:
       > searching for dependencies of /nix/store/pls2ibl2pv2pklkidszahbiv0hrbdvvv-cargo-1.65.0-x86_64-unknown-linux-gnu/bin/cargo
       >     libgcc_s.so.1 -> not found!
       > auto-patchelf: 2 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/pls2ibl2pv2pklkidszahbiv0hrbdvvv-cargo-1.65.0-x86_64-unknown-linux-gnu/libexec/cargo-credential-1password
       > error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/pls2ibl2pv2pklkidszahbiv0hrbdvvv-cargo-1.65.0-x86_64-unknown-linux-gnu/bin/cargo
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       > /nix/store/aa283g93zqf3111m66kawl6d5z3wlawd-stdenv-linux/setup: line 79: pop_var_context: head of shell_variables not a function context
       > /nix/store/aa283g93zqf3111m66kawl6d5z3wlawd-stdenv-linux/setup: line 1457: pop_var_context: head of shell_variables not a function context
       > /nix/store/aa283g93zqf3111m66kawl6d5z3wlawd-stdenv-linux/setup: line 1594: pop_var_context: head of shell_variables not a function context
  ```
