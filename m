From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Thu, 05 Oct 2023 14:49:51 +0000
Message-ID: <247766.c1749064659@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1749064659
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 888a8258eabeb665c7acc368360f487abb4f051a I think I should be generally happy with the 5 desktops I maintain (plus Budgie).

Made a screenshot for each desktop... Budgie, Cinnamon and Xfce are tested on 888a8258eabeb665c7acc368360f487abb4f051a, others are tested on 12b140ca8d9bd7762c3e2f86a608a42a83f3ae51.

https://github.com/NixOS/nixpkgs/assets/20080233/713fa691-f5f8-455d-bd1e-ee02838a334a https://github.com/NixOS/nixpkgs/assets/20080233/0b55b11c-f617-4519-a6e9-780bc4c3e711 https://github.com/NixOS/nixpkgs/assets/20080233/d1f470b7-cc38-418d-abc9-c299dfe995a5 https://github.com/NixOS/nixpkgs/assets/20080233/e708a4ab-5221-4082-8be5-ce0224fd38d8 https://github.com/NixOS/nixpkgs/assets/20080233/a0cb108b-19e3-4dc8-8856-c2be57981c93 https://github.com/NixOS/nixpkgs/assets/20080233/2552a82a-5e42-4c09-8d2e-11af085861ac

It is, probably, good to have the [jobset](https://hydra.nixos.org/jobset/nixpkgs/gnome) enabled now for this PR since from what I know other than `@fabianhjr` it looks like nobody was actually using this branch. I am aware of possible flaky tests reported in `#gnome:nixos.org`, and the I-haven't-tested-yet `telegram-desktop`, personally I will prefer seeing how Hydra says about it and handle them along the way.

Or @jtojnar do you still have pending fixups here? (I will likely be busy again starting from 7 Oct, please feel free to fixup if I am unavailable)

/cc @vcunat
