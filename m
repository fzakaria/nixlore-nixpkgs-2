From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: 0.11.6 -> 0.12.4
Date: Mon, 11 Jul 2022 12:42:51 +0000
Message-ID: <181098.c1180363464@nixpkgs.nixlore.dev>
In-Reply-To: <181098@nixpkgs.nixlore.dev>
References: <181098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181098#issuecomment-1180363464
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build currently fails with:
```
error: failed to run custom build command for `prost-build v0.9.0`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/prost-build-bd3d6b193ab048c4/build-script-build` (exit status: 101)
  --- stderr
  thread 'main' panicked at 'Failed to find the protoc binary. The PROTOC environment variable is not set, there is no bundled protoc for this platfo>
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```
