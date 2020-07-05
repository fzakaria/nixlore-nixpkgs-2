From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mypy: 0.780 -> 0.782
Date: Sun, 05 Jul 2020 20:46:52 +0000
Message-ID: <92354.c653937246@nixpkgs.nixlore.dev>
In-Reply-To: <92354@nixpkgs.nixlore.dev>
References: <92354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92354#issuecomment-653937246
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zfs-replicate` is also failing on master

```
$ hydra zfs-replicate                                                 
********************************************************************************
Unstable:
Build Status for nixpkgs.zfs-replicate.x86_64-linux on unstable
✖ (Failed) zfs-replicate-1.1.14 from 2020-06-26 - https://hydra.nixos.org/build/123239553

Last Builds:
✖ (Failed) zfs-replicate-1.1.14 from 2020-06-20 - https://hydra.nixos.org/build/122659639
✖ (Failed) zfs-replicate-1.1.14 from 2020-06-19 - https://hydra.nixos.org/build/122617130
✖ (Failed) zfs-replicate-1.1.14 from 2020-06-16 - https://hydra.nixos.org/build/122270327
✖ (Failed) zfs-replicate-1.1.14 from 2020-06-11 - https://hydra.nixos.org/build/122060284
✖ (Failed) zfs-replicate-1.1.14 from 2020-06-03 - https://hydra.nixos.org/build/120821203
✔ zfs-replicate-1.1.14 from 2020-05-12 - https://hydra.nixos.org/build/119099638
✔ zfs-replicate-1.1.14 from 2020-05-06 - https://hydra.nixos.org/build/118348726
✔ zfs-replicate-1.1.14 from 2020-04-28 - https://hydra.nixos.org/build/117847378
✔ zfs-replicate-1.1.14 from 2020-04-23 - https://hydra.nixos.org/build/117366734
********************************************************************************
Release 20.03:
Build Status for nixpkgs.zfs-replicate.x86_64-linux on 20.03
✔ zfs-replicate-1.1.14 from 2020-06-28 - https://hydra.nixos.org/build/123283264
