From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node2nix: Remove `node_` prefix in buildNodePackage
Date: Mon, 19 Jul 2021 01:30:18 +0000
Message-ID: <129697.c882160150@nixpkgs.nixlore.dev>
In-Reply-To: <129697@nixpkgs.nixlore.dev>
References: <129697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129697#issuecomment-882160150
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this PR, I'm getting the following error on darwin
```
error: hash mismatch in fixed-output derivation '/nix/store/rd4pn8wi4idacrpnixrvybqwm10750ad-58736093161f2d237c17e75a96529b018cd0ac64.patch.drv':
         specified: sha256-1nyuys8crzcICesAYAtAwlv7bjb4lu2U/5Bco7DDIbE=
            got:    sha256-UAw1SC/RdRgcy602bNOPLxacOy482larfOYlNgA6Lmo=
error: 1 dependencies of derivation '/nix/store/j72qkb6avlk8bi3lx9pcg5y8j7isgrxv-source-patched.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9s09w9ygs7nyiyq42cidwn6bagm5c70q-node2nix-1.9.0.drv' failed to build
```

I'm not sure if that is expected.
