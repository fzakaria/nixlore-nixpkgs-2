From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wasmtime: 0.21.0 -> 0.32.1
Date: Tue, 21 Dec 2021 15:01:01 +0000
Message-ID: <109571.c998848831@nixpkgs.nixlore.dev>
In-Reply-To: <109571@nixpkgs.nixlore.dev>
References: <109571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109571#issuecomment-998848831
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: failed to run custom build command for `v8 v0.33.0`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/v8-660f93a2f41d4306/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=src/binding.cc
  cargo:rerun-if-env-changed=CARGO
  cargo:rerun-if-env-changed=CARGO_MANIFEST_DIR
  cargo:rerun-if-env-changed=CARGO_PKG_VERSION
  cargo:rerun-if-env-changed=CCACHE
  cargo:rerun-if-env-changed=CLANG_BASE_PATH
  cargo:rerun-if-env-changed=DENO_TRYBUILD
  cargo:rerun-if-env-changed=DOCS_RS
  cargo:rerun-if-env-changed=GN
  cargo:rerun-if-env-changed=GN_ARGS
  cargo:rerun-if-env-changed=HOST
  cargo:rerun-if-env-changed=NINJA
  cargo:rerun-if-env-changed=OUT_DIR
  cargo:rerun-if-env-changed=PROFILE
  cargo:rerun-if-env-changed=RUSTY_V8_ARCHIVE
  cargo:rerun-if-env-changed=RUSTY_V8_MIRROR
  cargo:rerun-if-env-changed=SCCACHE
  cargo:rerun-if-env-changed=TARGET
  cargo:rerun-if-env-changed=V8_FORCE_DEBUG
  cargo:rerun-if-env-changed=V8_FROM_SOURCE
  download lockfile: "/build/source/target/x86_64-unknown-linux-gnu/release/build/lib_download.fslock"
  static lib URL: https://github.com/denoland/rusty_v8/releases/download/v0.33.0/librusty_v8_release_x86_64-unknown-linux-gnu.a
  cargo:rustc-link-search=/build/source/target/x86_64-unknown-linux-gnu/release/gn_out/obj
  Downloading https://github.com/denoland/rusty_v8/releases/download/v0.33.0/librusty_v8_release_x86_64-unknown-linux-gnu.a
  Downloading https://github.com/denoland/rusty_v8/releases/download/v0.33.0/librusty_v8_release_x86_64-unknown-linux-gnu.a...
  <urlopen error [Errno -2] Name or service not known>
  Retrying in 5 s ...
  Downloading https://github.com/denoland/rusty_v8/releases/download/v0.33.0/librusty_v8_release_x86_64-unknown-linux-gnu.a...
  <urlopen error [Errno -2] Name or service not known>
  Retrying in 10 s ...
  Downloading https://github.com/denoland/rusty_v8/releases/download/v0.33.0/librusty_v8_release_x86_64-unknown-linux-gnu.a...
  <urlopen error [Errno -2] Name or service not known>
  Retrying in 20 s ...
  Downloading https://github.com/denoland/rusty_v8/releases/download/v0.33.0/librusty_v8_release_x86_64-unknown-linux-gnu.a...
  <urlopen error [Errno -2] Name or service not known>
  Python downloader failed, trying with curl.

  --- stderr
  Traceback (most recent call last):
    File "./tools/download_file.py", line 64, in <module>
      sys.exit(main())
    File "./tools/download_file.py", line 59, in main
      DownloadUrl(args.url, f)
    File "./tools/download_file.py", line 45, in DownloadUrl
      raise e
  urllib2.URLError: <urlopen error [Errno -2] Name or service not known>
  thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }', /build/was>
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
error: build failed
```
