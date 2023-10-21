From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ejabberd:_23.01_=E2=86=92_23.10?=
Date: Sat, 21 Oct 2023 08:24:18 +0000
Message-ID: <257225.r1691214378@nixpkgs.nixlore.dev>
In-Reply-To: <257225@nixpkgs.nixlore.dev>
References: <257225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257225#pullrequestreview-1691214378
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you do something about the build failiure?

From ofborg:

```
checking for references to /build/ in /nix/store/nqhjj66kcs77ivkp0lzhh8qk50g63xca-ejabberd-deps-23.04...
error: hash mismatch in fixed-output derivation '/nix/store/c557rp54cfzp2p740gbd4a82q0sa6f1s-ejabberd-deps-23.04.drv':
         specified: sha256-azcnnG8GQ7fm3uZiZPelorvO8GbmzuxW8E2MiUb/SMo=
            got:    sha256-V5Bv3Jsx6k6jH4ra38pltgP8Un+CCCWflNbWHhZAb8U=
```

locally:

```
ejabberd-deps> checking for references to /tmp/nix-build-ejabberd-deps-23.04.drv-0/ in /nix/store/nqhjj66kcs77ivkp0lzhh8qk50g63xca-ejabberd-deps-23.04...
error: hash mismatch in fixed-output derivation '/nix/store/mlvg60c8pd7nyd33rqjg5c61595pc01a-ejabberd-deps-23.04.drv':
         specified: sha256-azcnnG8GQ7fm3uZiZPelorvO8GbmzuxW8E2MiUb/SMo=
            got:    sha256-1RJhDcYEch7QO+jECFVyoqIfanWM/RyWLsNzzvm/sbM=
```

~~the line `rm deps/.got` might be the reason~~
