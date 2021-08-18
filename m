From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.ply: 1.0.beta1-9e810b1 -> 2.1.1
Date: Wed, 18 Aug 2021 00:58:41 +0000
Message-ID: <134266.c900733398@nixpkgs.nixlore.dev>
In-Reply-To: <134266@nixpkgs.nixlore.dev>
References: <134266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134266#issuecomment-900733398
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134266` at bcb2def4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- linuxPackages-libre.ply <https://gist.github.com/c7bcd2f8e3591dbf2896d26e8f9a2f32>
- linuxPackages.ply <https://gist.github.com/6724ac745f9e07d4ad2ec1a41f934d56> (linuxPackages_5_10.ply ,linuxPackages_5_10_hardened.ply ,linuxPackages_hardened.ply)
- linuxPackages_4_14.ply <https://gist.github.com/9a4ece534a0136fbdbcad87524b19727> (linuxPackages_4_14_hardened.ply)
- linuxPackages_4_19.ply <https://gist.github.com/59282546a5c3005344d31d7c2281cbbf> (linuxPackages_4_19_hardened.ply)
- linuxPackages_4_4.ply <https://gist.github.com/d0353ab2278c3809f5da74e18baf3a03>
- linuxPackages_4_9.ply <https://gist.github.com/ddc44bfa7d756bd2452854f354685f49>
- linuxPackages_5_13.ply <https://gist.github.com/9a76be68280ee5565ce77616998bc9ec> (linuxPackages_latest.ply)
- linuxPackages_5_4.ply <https://gist.github.com/91d10199dae0c55312b977cdc6b60a30> (linuxPackages_5_4_hardened.ply)
- linuxPackages_hardkernel_4_14.ply <https://gist.github.com/4b64c08cfd263650c65bff4f89213d1e> (linuxPackages_hardkernel_latest.ply)
- linuxPackages_latest-libre.ply <https://gist.github.com/7327a5435ac9d7924443084f875d0504>
- linuxPackages_lqx.ply <https://gist.github.com/8f5520a870a7bec09aade60fa2d55ad5>
- linuxPackages_testing_bcachefs.ply <https://gist.github.com/5d3db752a3a797369506947ff9302b6e>
- linuxPackages_xanmod.ply <https://gist.github.com/e383e4d6d46e272c3e80d5ef9501b8f6>
- linuxPackages_zen.ply <https://gist.github.com/dbc9639c462b96c6a4dca128de71ae4e>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/ply/default.nix:37:5:
```
   |
37 |     license = [ licenses.gpl2 ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
