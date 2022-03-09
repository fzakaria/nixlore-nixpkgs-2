From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-nextest: init at 0.9.10
Date: Wed, 09 Mar 2022 20:38:43 +0000
Message-ID: <163483.c1063349474@nixpkgs.nixlore.dev>
In-Reply-To: <163483@nixpkgs.nixlore.dev>
References: <163483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163483#issuecomment-1063349474
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you manage to do `cargo-nextest nextest run`? I get this:
```
sanctity on  main [🤷‍ ×2] ➜ ./cargo-nextest nextest run help
Error: 
   0: cargo metadata execution failed
   1: No such file or directory (os error 2)

  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ BACKTRACE ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
                                ⋮ 2 frames hidden ⋮                               
   3: cargo_nextest::dispatch::App::new::h844a5c40c19124ec
      at <unknown source file>:<unknown line>
   4: cargo_nextest::dispatch::CargoNextestApp::exec::h2bffa76d1a3f292d
      at <unknown source file>:<unknown line>
   5: cargo_nextest::main::hf5e9e556a8449f6e
      at <unknown source file>:<unknown line>
   6: std::sys_common::backtrace::__rust_begin_short_backtrace::h788f13125a977060
      at <unknown source file>:<unknown line>
   7: std::rt::lang_start::{{closure}}::h5d8fd08891a4866c
      at <unknown source file>:<unknown line>
   8: std::rt::lang_start_internal::h1abfcb729282f74c
      at <unknown source file>:<unknown line>
   9: main<unknown>
      at <unknown source file>:<unknown line>
  10: __libc_start_main<unknown>
      at <unknown source file>:<unknown line>
  11: _start<unknown>
      at <unknown source file>:<unknown line>

Run with COLORBT_SHOW_HIDDEN=1 environment variable to disable frame filtering.
Run with RUST_BACKTRACE=full to include source snippets.
```
it works with `cargo run`
