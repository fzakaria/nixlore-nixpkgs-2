From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] netatalk 3.1.13 -> 3.1.13_3
Date: Sun, 16 Oct 2022 20:31:46 +0000
Message-ID: <193550.c1280051204@nixpkgs.nixlore.dev>
In-Reply-To: <193550@nixpkgs.nixlore.dev>
References: <193550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193550#issuecomment-1280051204
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi : seems like the build passes, could you merge?..

I tried again to build it as:

```
$ nix build github:NixOS/nixpkgs/pull/193550/merge#netatalk
error: hash mismatch in fixed-output derivation '/nix/store/43f8dd2dcr4xsxflryqag4nli0livslw-patch-etc_cnid__dbd_cmd__dbd__scanvol.c.drv':
         specified: sha256-1M7YeYEZThsV/XZdCEL2DnZSrTEvY/1aC70lsaEDEE0=
            got:    sha256-5QV+tQDo8/XeKwH/e5+Ne+kEOl2uvRDbHMaWysIB6YU=
error: 1 dependencies of derivation '/nix/store/wl6yby1p0jcm7mj4vlgxwvh6ng34ddci-netatalk-3.1.13_3.drv' failed to build
```

I think it's still the same issues I see in https://github.com/NixOS/nixpkgs/pull/193550#pullrequestreview-1141097836. Does the command work for you as is?
