From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 01 Feb 2021 21:40:09 +0000
Message-ID: <105439.c771177693@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-771177693
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have pushed the latest changes which should enable building bazel 3.7.2 on Linux and Darwin. 🤞

We have lift-off! 🚀 Thanks to everyone for showing so much determination and intelligence.

```
...

INFO: 24 processes: 9 internal, 13 processwrapper-sandbox, 2 worker.
[24 / 24] 2 / 2 tests; checking cached actions; last test: .../myproject:hello
INFO: Build completed successfully, 24 total actions
//examples/cpp:hello-success_test                                        PASSED in 1.3s
//examples/java-native/src/test/java/com/example/myproject:hello         PASSED in 0.8s

Executed 2 out of 2 tests: 2 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
INFO: Build completed successfully, 24 total actions

❯ /nix/store/qlda6hniigd4sknazlzdyxfgff8hj9p9-bazel-3.7.2/bin/bazel version
Build label: 3.7.2- (@non-git)
Build target: bazel-out/darwin-opt/bin/src/main/java/com/google/devtools/build/lib/bazel/BazelServer_deploy.jar
Build time: Tue. Jan. 1 00:00:00 1980 (315532800)
Build timestamp: 315532800
Build timestamp as int: 315532800
```
