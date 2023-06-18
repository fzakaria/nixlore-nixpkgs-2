From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.4.0_=E2=86=92_4.6.0?=
Date: Sun, 18 Jun 2023 17:38:27 +0000
Message-ID: <238422.c1596219377@nixpkgs.nixlore.dev>
In-Reply-To: <238422@nixpkgs.nixlore.dev>
References: <238422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238422#issuecomment-1596219377
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to go to bed. I’m starting up a real-world CI build on the AGPL FOSS code forge, SourceHut here: https://builds.sr.ht/~toastal/job/1009264 (without using Cachix). ~~If the build succeeds~~ Since this build succeeded, ~~then that should be~~ this is another test that the 4.6.0 patch is working.

From my local devShell for the project:

```sh-session
$ soupault --version
soupault 4.6.0

Copyright 2023 Daniil Baturin et al.
soupault is free software distributed under the MIT license.
Visit https://www.soupault.app for news and documentation.

Compiled with OCaml 4.14.1
```

The `flake.nix` overlay should be @ [this line](https://git.sr.ht/~toastal/toastal-website/tree/nix-soupault/item/flake.nix#L48). Until this is merged, the overlay should remain so anyone needing to override their local version can follow this file in the meantime.
