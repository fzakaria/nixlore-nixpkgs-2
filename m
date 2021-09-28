From: "billewanick" <billewanick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pict-rs: init at 0.3.0-alpha.37
Date: Tue, 28 Sep 2021 19:38:17 +0000
Message-ID: <139681.c929565248@nixpkgs.nixlore.dev>
In-Reply-To: <139681@nixpkgs.nixlore.dev>
References: <139681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139681#issuecomment-929565248
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139681` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pict-rs

Failure message generated is:
```
   ...
   Compiling url v2.2.2
   Compiling rand_chacha v0.3.1
   Compiling webpki v0.21.4
   Compiling sct v0.6.1
error: failed to run custom build command for `prost-build v0.8.0`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/prost-build-e39632f3e716cecf/build-script-build` (exit status: 101)
  --- stderr
  thread 'main' panicked at 'Failed to find the protoc binary. The PROTOC environment variable is not set, there is no bundled protoc for this platform, and protoc is not in the PATH', /build/pict-rs-0.3.0-alpha.37-vendor.tar.gz/prost-build/build.rs:105:10
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
error: build failed
```
