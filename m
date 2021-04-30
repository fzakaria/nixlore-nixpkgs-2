From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Fix build
Date: Fri, 30 Apr 2021 22:22:20 +0000
Message-ID: <121335.c830431625@nixpkgs.nixlore.dev>
In-Reply-To: <121335@nixpkgs.nixlore.dev>
References: <121335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121335#issuecomment-830431625
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

related to #111487, but not directly to this PR, rustc is broken on x86
```
builder for '/nix/store/sq7qf5yms654xir0dibrispgfv8p41vz-rustc-1.51.0.drv' failed with exit code 2; last 10 log lines:
      Finished dev [unoptimized + debuginfo] target(s) in 53.55s


  failed to execute command: "/nix/store/fhzrajri2q7c2nifww7wvksisqqkpmzb-llvm-11.1.0/bin/llvm-config" "--bindir"
  error: No such file or directory (os error 2)


  failed to run: /build/rustc-1.51.0-src/build/bootstrap/debug/bootstrap build --stage 2 --jobs 32
  Build completed unsuccessfully in 0:00:53
  make: *** [Makefile:12: all] Error 1
  ```
