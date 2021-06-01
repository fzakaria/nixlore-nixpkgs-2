From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] firefox: 88.0.1 -> 89.0
Date: Tue, 01 Jun 2021 00:08:21 +0000
Message-ID: <125136.c851723829@nixpkgs.nixlore.dev>
In-Reply-To: <125136@nixpkgs.nixlore.dev>
References: <125136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125136#issuecomment-851723829
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125136` at ff2a8bb9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- adoptopenjdk-icedtea-web <https://gist.github.com/21238058a2f46fd660a0c1d480be8d81>
- xulrunner <https://gist.github.com/dc9e77edb5f3c591c5d388ec0d78bfb1> (firefox-unwrapped)
- slimerjs <https://gist.github.com/c730cd383229052a1a5482c8a7ed88a4>

  1 package built successfully:

- rust-cbindgen_latest

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`checkFlags` cannot contain spaces, please use `checkFlagsArray` in Bash.

Near pkgs/development/tools/rust/cbindgen/latest.nix:22:3:
```
   |
22 |   checkFlags = [
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
