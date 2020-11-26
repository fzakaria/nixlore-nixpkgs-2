From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl: init at 2021-06-22-409efe02 (jpeg-xl reference implementation)
Date: Thu, 26 Nov 2020 01:51:20 +0000
Message-ID: <103160.c734027053@nixpkgs.nixlore.dev>
In-Reply-To: <103160@nixpkgs.nixlore.dev>
References: <103160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103160#issuecomment-734027053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 103160` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- jpeg-xl
```
hash mismatch in fixed-output derivation '/nix/store/05w2idsr1j896cjaxnd2hwiwk1sfq3hb-jpeg-xl-131953a':
  wanted: sha256:09vp73wqrhflv26xbikcpiw2bb37ffgc3skggpwycdcswn919m85
  got:    sha256:10xaqnmw48sz274m1gf2762xpy0sd453mmh10j8j432wx14y2pss
cannot build derivation '/nix/store/mrwwq6vfk4kikw7z8yjqx7zmrjj49a5j-jpeg-xl-2020-11-10-131953af.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ama94bv01n0bh6fdk1a4l7ls6y5j3phj-env.drv': 1 dependencies couldn't be built
```
