From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: mark working on aarch64-darwin
Date: Sun, 04 Jun 2023 08:55:49 +0000
Message-ID: <235835.c1575475898@nixpkgs.nixlore.dev>
In-Reply-To: <235835@nixpkgs.nixlore.dev>
References: <235835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235835#issuecomment-1575475898
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to work on `x86_64-darwin`:

```
fatal error: /nix/store/7k0d9rlzdfmyzc9p7hgcg1ns7gcfmzac-Toolchains/XcodeDefault.xctoolchain/bin/lipo: /private/tmp/nix-build-ghidra-10.3.drv-1/-670669.out and /private/tmp/nix-build-ghidra-10.3.drv-1/-513cdd.out have the same architectures (x86_64) and can't be in the same fat output file
clang-11: error: lipo command failed with exit code 1 (use -v to see invocation)
```
