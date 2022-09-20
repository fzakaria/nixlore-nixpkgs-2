From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustc.x86_64-darwin` presumably failing on M1 machines
Date: Tue, 20 Sep 2022 21:37:00 +0000
Message-ID: <162137.c1252941308@nixpkgs.nixlore.dev>
In-Reply-To: <162137@nixpkgs.nixlore.dev>
References: <162137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162137#issuecomment-1252941308
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(...)
rustc>    Compiling rustc_privacy v0.0.0 (/private/tmp/nix-build-rustc-1.63.0.drv-0/rustc-1.63.0-src/compiler/rustc_privacy)
rustc>    Compiling rustc_interface v0.0.0 (/private/tmp/nix-build-rustc-1.63.0.drv-0/rustc-1.63.0-src/compiler/rustc_interface)
rustc>    Compiling rustc_driver v0.0.0 (/private/tmp/nix-build-rustc-1.63.0.drv-0/rustc-1.63.0-src/compiler/rustc_driver)
rustc>    Compiling rustc_smir v0.0.0 (/private/tmp/nix-build-rustc-1.63.0.drv-0/rustc-1.63.0-src/compiler/rustc_smir)
rustc>     Finished release [optimized] target(s) in 5m 23s
rustc> Copying stage0 rustc from stage0 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
rustc> Assembling stage1 compiler (x86_64-apple-darwin)
rustc> Building stage1 std artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
rustc> error: process didn't exit successfully: `/private/tmp/nix-build-rustc-1.63.0.drv-0/rustc-1.63.0-src/build/bootstrap/debug/rustc -vV` (exit status: 254)
rustc> --- stderr
rustc> rustc exited with signal: 4
rustc> Build completed unsuccessfully in 0:06:29
rustc> make: *** [Makefile:12: all] Error 1
error: builder for '/nix/store/z33rpkr8j2g4xzwqy8gdvj2k7wa81i2b-rustc-1.63.0.drv' failed with exit code 2;
       last 10 log lines:
       >     Finished release [optimized] target(s) in 5m 23s
       > Copying stage0 rustc from stage0 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
       > Assembling stage1 compiler (x86_64-apple-darwin)
       > Building stage1 std artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
       > error: process didn't exit successfully: `/private/tmp/nix-build-rustc-1.63.0.drv-0/rustc-1.63.0-src/build/bootstrap/debug/rustc -vV` (exit status: 254)
       > --- stderr
       > rustc exited with signal: 4
       >
       > Build completed unsuccessfully in 0:06:29
       > make: *** [Makefile:12: all] Error 1
       For full logs, run 'nix log /nix/store/z33rpkr8j2g4xzwqy8gdvj2k7wa81i2b-rustc-1.63.0.drv'.
```
