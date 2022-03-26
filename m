From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ligo: 0.34.0 -> 0.36.0
Date: Sat, 26 Mar 2022 09:20:20 +0000
Message-ID: <162383.r922299140@nixpkgs.nixlore.dev>
In-Reply-To: <162383@nixpkgs.nixlore.dev>
References: <162383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162383#pullrequestreview-922299140
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Perhaps the dependency of `ppx_import` should be fixed first?~
```
error: hash mismatch in fixed-output derivation '/nix/store/f46y7mwk20q196n356l3d2cw6lzw36m7-source.drv':
         specified: sha256-aUN2ECSOO4a7GOrJMMTKaFyhU75f4/6ogp/Ur1ipS5A=
            got:    sha256-C50X2zFMOxCzo7RhJgqIaR9Bo47vL69GvXYomE5UqH8=
```

EDIT: my bad, this fetch is `ligo.src`.
