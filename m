From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_aerc:_0.12.0_=E2=86=92_0.13.0?=
Date: Sat, 22 Oct 2022 14:55:25 +0000
Message-ID: <197232.c1287817136@nixpkgs.nixlore.dev>
In-Reply-To: <197232@nixpkgs.nixlore.dev>
References: <197232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197232#issuecomment-1287817136
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 197232` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- aerc
```
error: hash mismatch in fixed-output derivation '/nix/store/sfafzpi5gspzp7cszvrm73mjg047f6rx-aerc-0.13.0-go-modules.drv':
         specified: sha256-pxGdoklgHARTGf20ACpUHYxo4dtQaAoD6iuKdKlzfvM=
            got:    sha256-Nx+k0PLPIx7Ia0LobXUOw7oOFVz1FXV49haAkRAVOcM=
error: 1 dependencies of derivation '/nix/store/y99b5ccjn211s2arvc92j7iyb383ais5-aerc-0.13.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3mdgka6vdh4sjs4kdj6l3c3w2vl860xq-review-shell.drv' failed to build
```
