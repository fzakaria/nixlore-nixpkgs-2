From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uthenticode: init at 1.0.4
Date: Thu, 14 Jan 2021 16:59:14 +0000
Message-ID: <109378.c760327003@nixpkgs.nixlore.dev>
In-Reply-To: <109378@nixpkgs.nixlore.dev>
References: <109378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109378#issuecomment-760327003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109378` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- uthenticode: log was empty

hash mismatch
```
hash mismatch in fixed-output derivation '/nix/store/m31blrhgagqknbzc0yavhpv3kmz2vmfd-40.patch':
wanted: sha256:1gnxv286z9mwkzr5jxsic5f8qxg83rpsf08npin5h6m9kznjfwaj
got:    sha256:0smafyfml72kzzrzqgjgrhbjkixm683a7ljv3vmisl2m6iikll05
cannot build derivation '/nix/store/9f9yahnbwm39mz7i2rc6iw3sn4f2xrgn-uthenticode-1.0.4.drv': 1 dependencies couldn't be built 
cannot build derivation '/nix/store/g4ha7g1vr4g8wb5bz0gqgfqddpc3hraa-env.drv': 1 dependencies couldn't be built
```
