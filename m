From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] coreutils: 9.0 -> 9.1
Date: Fri, 27 May 2022 17:43:34 +0000
Message-ID: <169046.c1139887324@nixpkgs.nixlore.dev>
In-Reply-To: <169046@nixpkgs.nixlore.dev>
References: <169046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169046#issuecomment-1139887324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lets see in what spectacular way darwin breaks this time. 🎉 


---

Is that preexisting on aarch64-darwin? ._.


```
gzipping man pages under /nix/store/hba69jz5b4hx6xwbc2l7d0ixkgb64c4p-pkg-config-0.29.2-man/share/man/
strip is /nix/store/lcps6crrdrv99scbwf7yhpgp6fav8g0q-bootstrap-stage0-clang-wrapper-11.1.0/bin/strip
strip is /nix/store/lcps6crrdrv99scbwf7yhpgp6fav8g0q-bootstrap-stage0-clang-wrapper-11.1.0/bin/strip
error: derivation '/nix/store/06kgx54c6ip07js1kjyarm2piyjiwiaf-pkg-config-wrapper-0.29.2.drv' requires non-existent output 'doc' from input derivation '/nix/store/wznd9v3d5dszaivjj57y9bf1s8cfdrg1-pkg-config-0.29.2.drv'
``` 

---

@ofborg build pkg-config
