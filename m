From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pulumi: fix hash
Date: Mon, 17 Oct 2022 10:42:58 +0000
Message-ID: <196039.c1280657409@nixpkgs.nixlore.dev>
In-Reply-To: <196039@nixpkgs.nixlore.dev>
References: <196039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196039#issuecomment-1280657409
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review and CI both disagree about this PR's current hash
```
error: hash mismatch in fixed-output derivation '/nix/store/0pskvqj1damv7mhkljvvwngr4mh8nqj5-source.drv':
         specified: sha256-J9vYrIRoXVcO1cvh7TSeVqgemOg75c5YueICE66475s=
            got:    sha256-LbPXCwU6aJp+z5scfej5Reo2X8QUvZpASWkcDBBF1J0=
error: 1 dependencies of derivation '/nix/store/dagxshpv7wvi9lj0qsiw7yqblafi81sk-python3.10-pulumi-3.43.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bibmwpmk8ndfrcccqqdd7k2rwknyir28-python3.10-pulumi-aws-5.17.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b9krgv42dkl2dzmm08mzsm71y0r0aygh-python3.9-pulumi-3.43.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9bqklvp5kcyy0c8w3dxlyg3kzh9ndaf8-python3.9-pulumi-aws-5.17.0.drv' failed to build
error: 4 dependencies of derivation '/nix/store/lkkfcjbcds6k0kzv5fsnlif0q1b4rllm-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/196039

4 packages failed to build:
python310Packages.pulumi python310Packages.pulumi-aws python39Packages.pulumi python39Packages.pulumi-aws
```
