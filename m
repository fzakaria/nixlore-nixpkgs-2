From: "cjab" <cjab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oracle-instantclient: add instantclient-tools
Date: Sun, 11 Jul 2021 04:08:15 +0000
Message-ID: <129706.c877737982@nixpkgs.nixlore.dev>
In-Reply-To: <129706@nixpkgs.nixlore.dev>
References: <129706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129706#issuecomment-877737982
X-GitHub-Login: cjab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 129706` at [e3b7280](https://github.com/NixOS/nixpkgs/commit/e3b728074c0dca9c9ca5cc7bb36bb216dfe6b534) run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 9 packages failed to build:
> * [perl530Packages.DBDOracle](https://gist.github.com/8c93bf0434a1352e0eea712af5f44888)
> * [perl532Packages.DBDOracle](https://gist.github.com/b4d3aed9cb021a45f354dbd5e1a77553)
> * [php74Extensions.oci8](https://gist.github.com/8f2be68742047436f2f1d7ba7da24438)
> * [php74Extensions.pdo_oci](https://gist.github.com/14e779b7a120072527de4ec8a6bd2bea)
> * [php80Extensions.oci8](https://gist.github.com/6cbb368822b1f3fa0f8b29092719d4e1)
> * [php80Extensions.pdo_oci](https://gist.github.com/e5fe912c2b0d2ff83db55ab9343cbd7a)
> * [python38Packages.cx_oracle](https://gist.github.com/a9849f8190a4f289769c7e0557cb99fd)
> * [python38Packages.patator](https://gist.github.com/b52a4a1a2a45d933f567363d48ba8af7)
> * [python39Packages.cx_oracle](https://gist.github.com/530c7a02aaf7d415ef866b57cf2320cb)
> 
> Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
> Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

Updated with the correct hashes for instantclient-tools-linux.x64-19.3.0.0.0dbru.zip.drv and instantclient-tools-macos.x64-19.3.0.0.0dbru.zip.drv

The other packages are fixed by this but `python39Packages.cx_oracle` is still failing. However, it appears to be broken before these changes.
