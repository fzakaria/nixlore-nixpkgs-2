From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: composer2 as default composer
Date: Sat, 27 Feb 2021 11:50:14 +0000
Message-ID: <114554.c787061054@nixpkgs.nixlore.dev>
In-Reply-To: <114554@nixpkgs.nixlore.dev>
References: <114554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114554#issuecomment-787061054
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114554` at ad990d49 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built:

- adminer <https://gist.github.com/a107b22696e7c41e4f3bfd617e4cbe77>
- php73Packages.composer <https://gist.github.com/b4db96ab339b91a1f4e5443488a6d52f>
- php73Packages.composer1 <https://gist.github.com/1e54ef1555272ff8017eaa0f49404544>
- php73Packages.php-parallel-lint <https://gist.github.com/367e3371a581d8020a006d1fbf0d6177>
- phpPackages.composer <https://gist.github.com/c2e72b072531e943c63d7e5c9af49655> (php74Packages.composer)
- phpPackages.composer1 <https://gist.github.com/2bedf0a607756f28b3a308352e406934> (php74Packages.composer1)
- phpPackages.php-parallel-lint <https://gist.github.com/f6cb40e6cbb25cc5be00c7eb780d66c4> (php74Packages.php-parallel-lint)
- php80Packages.composer <https://gist.github.com/1c4a3b5d0dbe847ec77fe5992829b02b>
- php80Packages.composer1 <https://gist.github.com/0373cabb2237d9701b7588fdb7308939>
- php80Packages.php-parallel-lint <https://gist.github.com/9045371f8ecf4e2c907700d45ed1c466>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/php-packages/composer/1.x.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/php-packages/composer/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
