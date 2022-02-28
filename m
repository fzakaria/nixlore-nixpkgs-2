From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `rustc.x86_64-darwin` presumably failing on M1 machines
Date: Mon, 28 Feb 2022 02:08:54 +0000
Message-ID: <162137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162137
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/pull/161366#issuecomment-1049554592

https://hydra.nixos.org/build/167966706#tabs-buildsteps
```
   Compiling rustc-main v0.0.0 (/private/tmp/nix-build-rustc-1.58.1.drv-0/rustc-1.58.1-src/compiler/rustc)
    Finished release [optimized] target(s) in 30m 55s
Copying stage0 rustc from stage0 (x86_64-apple-darwin -> x86_64-apple-darwin / x86_64-apple-darwin)
Assembling stage1 compiler (x86_64-apple-darwin)
Building stage1 std artifacts (x86_64-apple-darwin -> x86_64-apple-darwin)
error: process didn't exit successfully: `/private/tmp/nix-build-rustc-1.58.1.drv-0/rustc-1.58.1-src/build/bootstrap/debug/rustc -vV` (exit status: 254)
--- stderr
rustc exited with signal: 4
```

Doesn't fail on my Intel Mac. Can somebody reproduce? Anyone knows how to change the build to get a verbose error?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162137
