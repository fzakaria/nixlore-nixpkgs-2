From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wasmtime: 0.21.0 -> 0.32.1
Date: Thu, 31 Mar 2022 17:09:32 +0000
Message-ID: <109571.c1084867905@nixpkgs.nixlore.dev>
In-Reply-To: <109571@nixpkgs.nixlore.dev>
References: <109571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109571#issuecomment-1084867905
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result:

```
test result: ok. 651 passed; 0 failed; 10 ignored; 0 measured; 0 filtered out; finished in 2.98s

     Running tests/host_segfault.rs (target/x86_64-unknown-linux-gnu/release/deps/host_segfault-dfa84a10b5c36f5e)
     Running tests/rlimited-memory.rs (target/x86_64-unknown-linux-gnu/release/deps/rlimited_memory-b950922710447172)

running 1 test
test custom_limiter_detect_os_oom_failure ... ok

test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
installing
Executing cargoInstallHook
Finished cargoInstallHook
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2033v0j18n0psbncxh3j6vgd5spi6h96-wasmtime-0.32.1
shrinking /nix/store/2033v0j18n0psbncxh3j6vgd5spi6h96-wasmtime-0.32.1/bin/wasmtime
strip is /nix/store/xiq6j4jsyj351p8q3yw9cg1hdqp9m685-gcc-wrapper-10.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/2033v0j18n0psbncxh3j6vgd5spi6h96-wasmtime-0.32.1/bin
patching script interpreter paths in /nix/store/2033v0j18n0psbncxh3j6vgd5spi6h96-wasmtime-0.32.1
checking for references to /build/ in /nix/store/2033v0j18n0psbncxh3j6vgd5spi6h96-wasmtime-0.32.1...
/nix/store/2033v0j18n0psbncxh3j6vgd5spi6h96-wasmtime-0.32.1
```
