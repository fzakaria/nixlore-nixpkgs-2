From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv.composeAndroidPackages: failed to build ndk 23.0.7272597-rc3
Date: Tue, 06 Jul 2021 16:10:39 +0000
Message-ID: <126910.c874893835@nixpkgs.nixlore.dev>
In-Reply-To: <126910@nixpkgs.nixlore.dev>
References: <126910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126910#issuecomment-874893835
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
searching for dependencies of toolchains/renderscript/prebuilt/linux-x86_64/bin/bcc_compat
  libbcc.so -> not found!
  libbcinfo.so -> not found!
  libLLVM.so -> not found!
  libc++.so -> found: /nix/store/madlmw5y19a8miwpjq1havr9mzqmxs8z-libcxx-7.1.0/lib/libc++.so
  libncurses.so.5 -> found: /nix/store/jrrh4c5wdmrf61msllp11dirzqwyg69p-ncurses-6.2-abi5-compat/lib/libncurses.so.5
  libtinfo.so.5 -> found: /nix/store/jrrh4c5wdmrf61msllp11dirzqwyg69p-ncurses-6.2-abi5-compat/lib/libtinfo.so.5
setting RPATH to: /nix/store/madlmw5y19a8miwpjq1havr9mzqmxs8z-libcxx-7.1.0/lib:/nix/store/jrrh4c5wdmrf61msllp11dirzqwyg69p-ncurses-6.2-abi5-compat/lib:/nix/store/jrrh4c5wdmrf61msllp11dirz>
searching for dependencies of toolchains/renderscript/prebuilt/linux-x86_64/bin/llvm-rs-cc
  libclang.so -> not found!
  libLLVM.so -> not found!
  libc++.so -> found: /nix/store/madlmw5y19a8miwpjq1havr9mzqmxs8z-libcxx-7.1.0/lib/libc++.so
  libncurses.so.5 -> found: /nix/store/jrrh4c5wdmrf61msllp11dirzqwyg69p-ncurses-6.2-abi5-compat/lib/libncurses.so.5
  libtinfo.so.5 -> found: /nix/store/jrrh4c5wdmrf61msllp11dirzqwyg69p-ncurses-6.2-abi5-compat/lib/libtinfo.so.5
setting RPATH to: /nix/store/madlmw5y19a8miwpjq1havr9mzqmxs8z-libcxx-7.1.0/lib:/nix/store/jrrh4c5wdmrf61msllp11dirzqwyg69p-ncurses-6.2-abi5-compat/lib:/nix/store/jrrh4c5wdmrf61msllp11dirz>
autoPatchelfHook could not satisfy dependency libbcinfo.so wanted by toolchains/renderscript/prebuilt/linux-x86_64/bin/bcc_compat
autoPatchelfHook could not satisfy dependency libLLVM.so wanted by toolchains/renderscript/prebuilt/linux-x86_64/bin/llvm-rs-cc
autoPatchelfHook could not satisfy dependency libclang.so wanted by toolchains/renderscript/prebuilt/linux-x86_64/bin/llvm-rs-cc
autoPatchelfHook could not satisfy dependency libbcc.so wanted by toolchains/renderscript/prebuilt/linux-x86_64/bin/bcc_compat
Add the missing dependencies to the build inputs or set autoPatchelfIgnoreMissingDeps=true
```

Looks like more missing deps with NDK rc5.
