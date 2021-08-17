From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdal: 2.2.0 -> 2.3.0
Date: Tue, 17 Aug 2021 16:33:07 +0000
Message-ID: <134436.c900449444@nixpkgs.nixlore.dev>
In-Reply-To: <134436@nixpkgs.nixlore.dev>
References: <134436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134436#issuecomment-900449444
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134436` at f163e03c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pdal <https://gist.github.com/802b3a9d3e399dcff0812e972c1a5e33>

  1 package skipped due to time constraints:

- cloudcompare

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134436` at 3d639aec run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- cloudcompare
- pdal

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/pdal/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
