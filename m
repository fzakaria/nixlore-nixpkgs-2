From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tunefish: init at unstable 2020-08-13
Date: Sat, 29 Aug 2020 17:44:00 +0000
Message-ID: <96539.c683321285@nixpkgs.nixlore.dev>
In-Reply-To: <96539@nixpkgs.nixlore.dev>
References: <96539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96539#issuecomment-683321285
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:

```
builder for '/nix/store/26m9x2m0imflbfpq0cvbf0p6lckwiv93-webkitgtk-2.28.4.drv' failed with exit code 1; last 10 log lines:
  clang-7: error: clang frontend command failed due to signal (use -v to see invocation)
  clang version 7.1.0 (tags/RELEASE_710/final)
  Target: x86_64-unknown-linux-gnu
  Thread model: posix
  InstalledDir: /nix/store/dkd18vj3sbbigpii1kdgg0qlz4d3yj1k-clang-7.1.0/bin
  clang-7: note: diagnostic msg: PLEASE submit a bug report to  and include the crash backtrace, preprocessed source, and associated run script.
  clang-7: error: unable to execute command: Segmentation fault
  clang-7: note: diagnostic msg: Error generating preprocessed source(s).
  ninja: build stopped: subcommand failed.
  builder for '/nix/store/26m9x2m0imflbfpq0cvbf0p6lckwiv93-webkitgtk-2.28.4.drv' failed with exit code 1
cannot build derivation '/nix/store/ddx8783l86hsrgpnpclsf5zjj9dsbzf4-tunefish-unstable-2020-08-13.drv': 1 dependencies couldn't be built
```
