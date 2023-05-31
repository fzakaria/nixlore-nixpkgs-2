From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-hookshot: 4.0.0 -> 4.1.0
Date: Wed, 31 May 2023 19:50:05 +0000
Message-ID: <234773.c1570846984@nixpkgs.nixlore.dev>
In-Reply-To: <234773@nixpkgs.nixlore.dev>
References: <234773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234773#issuecomment-1570846984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we try adding iconv for darwin? Otherwise please mark it broken.
```
hookshot/target/release/build/markup5ever-fe48539dfa75bf64/build_script_build-fe48539dfa75bf64" "-Wl,-dead_strip" "-nodefaultlibs"
  = note: ld: library not found for -liconv
          clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
          
error: could not compile `markup5ever` due to previous error
warning: build failed, waiting for other jobs to finish...
Internal Error: Command failed: cargo build --release --target x86_64-apple-darwin
    at checkExecSyncError (node:child_process:885:11)
    at Object.execSync (node:child_process:957:15)
    at BuildCommand.<anonymous> (/nix/store/afndff0pcbiy12n5gdbp2a098s1a92wa-napi-rs-cli-2.12.0/lib/napi-rs-cli/index.js:27918:26)
    at Generator.next (<anonymous>)
    at /nix/store/afndff0pcbiy12n5gdbp2a098s1a92wa-napi-rs-cli-2.12.0/lib/napi-rs-cli/index.js:3467:71
    at new Promise (<anonymous>)
    at __awaiter$1 (/nix/store/afndff0pcbiy12n5gdbp2a098s1a92wa-napi-rs-cli-2.12.0/lib/napi-rs-cli/index.js:3463:12)
    at BuildCommand.execute (/nix/store/afndff0pcbiy12n5gdbp2a098s1a92wa-napi-rs-cli-2.12.0/lib/napi-rs-cli/index.js:27806:16)
    at BuildCommand.validateAndExecute (/nix/store/afndff0pcbiy12n5gdbp2a098s1a92wa-napi-rs-cli-2.12.0/lib/napi-rs-cli/index.js:1993:37)
error: builder for '/nix/store/ds29q3ahrhhakffzh0wimg4ssyg3ahr8-matrix-hookshot-4.1.0.drv' failed with exit code 1;
```
