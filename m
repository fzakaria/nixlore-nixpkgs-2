From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fixed building with cliSupport = false
Date: Tue, 23 Feb 2021 21:45:58 +0000
Message-ID: <114173.c784534616@nixpkgs.nixlore.dev>
In-Reply-To: <114173@nixpkgs.nixlore.dev>
References: <114173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114173#issuecomment-784534616
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114173` at a2ed1040 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- pulseeffects-legacy
- pulseeffects-pw

  1 package failed to build:

- libsForQt512.kcachegrind <https://gist.github.com/3334083cd4489efc645cb90fd11d3fa3>

  20 packages built:

- adminer <https://gist.github.com/9c0782d8249da0d2e53fa71ca6e4e345>
- arcanist <https://gist.github.com/72ab3807ec4101d65cbeecb8ba6fcff8>
- drush <https://gist.github.com/c695ce09455a776a9b566b23fc619263>
- engelsystem <https://gist.github.com/c76ffffb10ab2c4ae687fd8d6628fa88>
- icingaweb2 <https://gist.github.com/54eab1352fe25e86186a00b01a923ba1>
- libsForQt5.kcachegrind <https://gist.github.com/705daddfdedf6894ae0e7c7fd01bc044> (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- libsForQt514.kcachegrind <https://gist.github.com/245ad443bdaa7fed0894a3c13d4e7570>
- lsp-plugins <https://gist.github.com/0aede833a96bea6a51b1f76f07d2321b>
- matomo <https://gist.github.com/ed26d41743ddc4543a00cfd84872bfa3>
- matomo-beta <https://gist.github.com/99fcfdbc46cdd8bb366288f23d65076f>
- nagios <https://gist.github.com/6cde8f997718ae7ac0b780845dcde682>
- nextcloud-news-updater <https://gist.github.com/ba9714c3893e7e1e6f255d98d159b997>
- phoronix-test-suite <https://gist.github.com/54dcddde2499edac7e28d3284b8df941>
- php (php74)
- php73
- php80
- qcachegrind <https://gist.github.com/1133ff65087df1625dd0fca4b56e665e>
- unit <https://gist.github.com/d9289c3a5f4646cf275ad590cf9a63ef>
- wp-cli
- yle-dl <https://gist.github.com/b89f1f9c3b56999f41c43d5ec0745be7>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/php/generic.nix:262:23:
```
    |
262 |           patches = [ ./fix-paths-php7.patch ] ++ extraPatches;
    |                       ^
```
- warning: unused-argument

Unused argument: `config`.
Near pkgs/development/interpreters/php/generic.nix:8:45:
```
  |
8 |     { callPackage, lib, stdenv, nixosTests, config, fetchurl, makeWrapper
  |                                             ^
```
--------

Result of `nixpkgs-review pr 114173` at a2ed1040 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- hhvm
- php73Packages.phpmd

  1 package failed to build:

- libsForQt512.kcachegrind <https://gist.github.com/d377029d80d784e3369228f2f7bc92d9>

  55 packages built:

- adminer <https://gist.github.com/dbc3954474889dbc7b668e69ce6d6dfb>
- arcanist <https://gist.github.com/05dfc53fea343cacad06bc2cfd1d6f2c>
- drush <https://gist.github.com/d59dcd371302ce7908dabfd98885be7a>
- engelsystem <https://gist.github.com/14c281dbf999f4583e52ced8b9fad31e>
- icingaweb2 <https://gist.github.com/13630144ad688eb4f18f04a117a96eb4>
- libsForQt5.kcachegrind <https://gist.github.com/b9aadae9e2af8df3a36e71ba00ac46b0> (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- libsForQt514.kcachegrind <https://gist.github.com/f88dd4fe265ba51f3ad9663b6829daf0>
- lsp-plugins <https://gist.github.com/930214a93f1c357ab0b13e6d8499611e>
- matomo <https://gist.github.com/da892804f8a362c74975d86e85fd0cb1>
- matomo-beta <https://gist.github.com/11a7329c1eee63f8a56c2bfba4ac504f>
- nagios <https://gist.github.com/72a53466cc112c1138e418b2acae40ee>
- nextcloud-news-updater <https://gist.github.com/d300aaa4293f26d408ed9f1b07cd4463>
- phoronix-test-suite <https://gist.github.com/5e284dd889bb68ea98a503770b397fb5>
- php (php74)
- php73
- php73Packages.box <https://gist.github.com/0426325229b2d5f5a8595404eabbd904>
- php73Packages.composer <https://gist.github.com/2f0166d3fc69bd77e21483ed21a054de>
- php73Packages.composer2 <https://gist.github.com/058fe43bfeff86b9badc6b077dea76bc>
- php73Packages.php-cs-fixer <https://gist.github.com/139becc71532c8e908dcf902e2b4090f>
- php73Packages.php-parallel-lint <https://gist.github.com/6b6a603467624828f295c2546a6512fb>
- php73Packages.phpcbf <https://gist.github.com/6eceeb021eeb5df8dec4282f138e1a70>
- php73Packages.phpcs <https://gist.github.com/7da88ffb5b1db50246050c7357e2364b>
- php73Packages.phpstan <https://gist.github.com/89510bd3e37181ee0c2f4c68cad95a63>
- php73Packages.psalm <https://gist.github.com/a71d772bc973dcc872642ade755a293f>
- php73Packages.psysh <https://gist.github.com/840288b41fdb0dc427fe5c37976127d1>
- phpPackages.box <https://gist.github.com/9efebc37bdca85b21c2b035fb11b73ed> (php74Packages.box)
- phpPackages.composer <https://gist.github.com/ea805660f9d05fefcf58fadc88f3f1d5> (php74Packages.composer)
- phpPackages.composer2 <https://gist.github.com/d6fc6fd38c79914e7f575c2dc7e6e9b8> (php74Packages.composer2)
- phpPackages.php-cs-fixer <https://gist.github.com/20a3e4e91a1b23ef996e2893b575f3ad> (php74Packages.php-cs-fixer)
- phpPackages.php-parallel-lint <https://gist.github.com/ea5430f99b4cb5f8bfb1056d9f64a580> (php74Packages.php-parallel-lint)
- phpPackages.phpcbf <https://gist.github.com/089244632273d5f2bcf934c2c9b7ce8b> (php74Packages.phpcbf)
- phpPackages.phpcs <https://gist.github.com/5739cb14833acb65138d85fce6bb231c> (php74Packages.phpcs)
- phpPackages.phpmd <https://gist.github.com/c3fbfe94e66a78233dde5a2af61608f3> (php74Packages.phpmd)
- phpPackages.phpstan <https://gist.github.com/1cb84c3a32db0643080735207edab2fc> (php74Packages.phpstan)
- phpPackages.psalm <https://gist.github.com/f3215339c2ff06140bc457dee3685128> (php74Packages.psalm)
- phpPackages.psysh <https://gist.github.com/19e10b90c22b4d4cc8be2671e2a6504a> (php74Packages.psysh)
- php80
- php80Packages.box <https://gist.github.com/f9185be5c68d692f74fe13019d36d167>
- php80Packages.composer <https://gist.github.com/b3e38946ccdd43ecb7fa5b23a34ee526>
- php80Packages.composer2 <https://gist.github.com/d20d72b7eb541d3c96d41d69b3386f68>
- php80Packages.php-cs-fixer <https://gist.github.com/fd0d29c8f6d86da9b465dfc2134b19d4>
- php80Packages.php-parallel-lint <https://gist.github.com/b243014a107511496f6632e206a49523>
- php80Packages.phpcbf <https://gist.github.com/7c7074e19801bbed3c73f8aa9e1a89b5>
- php80Packages.phpcs <https://gist.github.com/f4d0ddff54be58c414a3646f45a2e21d>
- php80Packages.phpmd <https://gist.github.com/d5f0eee29968e8100df86aa9c2289d9a>
- php80Packages.phpstan <https://gist.github.com/02a856081dc0b65a5b76897288999f59>
- php80Packages.psalm <https://gist.github.com/04af9b2d2f683c1079d92b88fc534310>
- php80Packages.psysh <https://gist.github.com/e8fd6b19a875ef2037ba814713cee4cc>
- pulseeffects-legacy <https://gist.github.com/47d61aeeb08ee1fb98481c0b7c54aedf>
- pulseeffects-pw <https://gist.github.com/b9ae4b11c623a65a60bea0ed2121a93c>
- qcachegrind <https://gist.github.com/3ab914002e1b560b8a28ef961b08b260>
- rss-bridge-cli
- unit <https://gist.github.com/6e05d5fae11912c25ba366d4af004dd8>
- wp-cli
- yle-dl <https://gist.github.com/12f67d6328148e2564455c235376406c>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/php/generic.nix:262:23:
```
    |
262 |           patches = [ ./fix-paths-php7.patch ] ++ extraPatches;
    |                       ^
```
- warning: unused-argument

Unused argument: `config`.
Near pkgs/development/interpreters/php/generic.nix:8:45:
```
  |
8 |     { callPackage, lib, stdenv, nixosTests, config, fetchurl, makeWrapper
  |                                             ^
```
