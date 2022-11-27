From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tensorflow: 2.10.0 -> 2.10.1, tensorflow-bin: 2.9.1 -> 2.9.3
Date: Sun, 27 Nov 2022 13:52:36 +0000
Message-ID: <201997.c1328251696@nixpkgs.nixlore.dev>
In-Reply-To: <201997@nixpkgs.nixlore.dev>
References: <201997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201997#issuecomment-1328251696
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And if I switch it to that hash I get:

```
ERROR: /private/tmp/nix-build-tensorflow-2.10.1.drv-0/output/external/llvm-project/llvm/BUILD.bazel:172:11: Compiling llvm/lib/Support/Path.cpp failed: (Exit 1): cc_wrapper.sh failed: error executing command external/local_config_cc/cc_wrapper.sh -U_FORTIFY_SOURCE -fstack-protector -Wall -Wthread-safety -Wself-assign -fcolor-diagnostics -fno-omit-frame-pointer -g0 -O2 '-D_FORTIFY_SOURCE=1' -DNDEBUG ... (remaining 77 arguments skipped)

Use --sandbox_debug to see verbose messages from the sandbox and retain the sandbox build root for debugging
warning: unknown warning option '-Wno-stringop-truncation'; did you mean '-Wno-string-conversion'? [-Wunknown-warning-option]
In file included from external/llvm-project/llvm/lib/Support/Path.cpp:1199:
external/llvm-project/llvm/lib/Support/Unix/Path.inc:797:9: error: no member named 'futimens' in the global namespace
  if (::futimens(FD, Times))
      ~~^
1 warning and 1 error generated.
```
