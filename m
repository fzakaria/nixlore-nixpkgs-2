From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwninit: init at 3.2.0
Date: Mon, 06 Jun 2022 00:40:00 +0000
Message-ID: <176458.r996062036@nixpkgs.nixlore.dev>
In-Reply-To: <176458@nixpkgs.nixlore.dev>
References: <176458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176458#pullrequestreview-996062036
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 176458` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pwninit
```
error: builder for '/nix/store/k2k0wz79d24nsafzwzbfp1xys7vinlca-pwninit-3.2.0.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling reqwest v0.11.9
       >    Compiling pwninit v3.2.0 (/private/tmp/nix-build-pwninit-3.2.0.drv-0/source)
       > error: linking with `/nix/store/rr7nsvr2x8ra1zd42rhwclpk71r0a63m-clang-wrapper-11.1.0/bin/cc` failed: exit status: 1
       >   |
       >   = note: "/nix/store/rr7nsvr2x8ra1zd42rhwclpk71r0a63m-clang-wrapper-11.1.0/bin/cc" "-m64" "-arch" "x86_64" "/private/tmp/nix-build-pwninit-3.2.0.drv-0/source/target/x86_64-apple-darwin/release/deps/pwninit-0c4e1ed6eb77b4ad.pwninit.b4bf9ee8-cgu.4.rcgu.o" "-L" "/private/tmp/nix-build-pwninit-3.2.0.drv-0/source/target/x86_64-apple-darwin/release/deps" "-L" "/private/tmp/nix-build-pwninit-3.2.0.drv-0/source/target/release/deps" "-L" "/nix/store/wdkckampbl0iz7kdl8w70b7cf63n0kcf-xz-5.2.5/lib" "-L" "/private/tmp/nix-build-pwninit-3.2.0.drv-0/source/target/x86_64-apple-darwin/release/build/zstd-sys-704978891f088fcc/out" "-L" "/nix/store/r7c3xwwpq0gyja1zsp37fpjfz15xn75n-rustc-1.61.0/lib/rustlib/x86_64-apple-darwin/lib" "/private/tmp/nix-build-pwninit-3.2.0.drv-0/rustcwmj6w4/libzstd_sys-afaecc0d3251bd5f.rlib" "/nix/store/r7c3xwwpq0gyja1zsp37fpjfz15xn75n-rustc-1.61.0/lib/rustlib/x86_64-apple-darwin/lib/libcompiler_builtins-f13ca9014bed4545.rlib" "-framework" "Security" "-framework" "CoreFoundation" "-llzma" "-liconv" "-lSystem" "-lresolv" "-lc" "-lm" "-liconv" "-L" "/nix/store/r7c3xwwpq0gyja1zsp37fpjfz15xn75n-rustc-1.61.0/lib/rustlib/x86_64-apple-darwin/lib" "-o" "/private/tmp/nix-build-pwninit-3.2.0.drv-0/source/target/x86_64-apple-darwin/release/deps/pwninit-0c4e1ed6eb77b4ad" "-Wl,-dead_strip" "-nodefaultlibs"
       >   = note: ld: framework not found Security
       >           clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       >
       > error: could not compile `pwninit` due to previous error
       For full logs, run 'nix log /nix/store/k2k0wz79d24nsafzwzbfp1xys7vinlca-pwninit-3.2.0.drv'.
error: 1 dependencies of derivation '/nix/store/i902af63i45c9ivbl5v7sziiwl7i1mr6-review-shell.drv' failed to build
```
