From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] php74.extensions.iconv: fix error signalling
Date: Sun, 23 May 2021 12:38:23 +0000
Message-ID: <124138.c846556762@nixpkgs.nixlore.dev>
In-Reply-To: <124138@nixpkgs.nixlore.dev>
References: <124138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124138#issuecomment-846556762
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124138` at b39ac7cf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- hhvm
- libsForQt512.kcachegrind
- libsForQt514.kcachegrind
- php73Packages.phpmd

  43 packages failed to build:

- adminer <https://gist.github.com/31b369e20bda5c7c36a9047460a8a8fc>
- php <https://gist.github.com/0dcfa9f2c56d393f2fbb53dc3c5310e3> (apacheHttpdPackages.php ,php74)
- arcanist <https://gist.github.com/750b5d54347bc82196a8c73852d693a8>
- bookstack <https://gist.github.com/76409240753ce406c764559cfc64fec7>
- drush <https://gist.github.com/82c410c0fe41c92846b0b05f5b8102cd>
- icingaweb2 <https://gist.github.com/9d3c59da5e5632a817650a10fa779790>
- libsForQt5.kcachegrind <https://gist.github.com/fc0d00668e7cde858a036848d65d50ea> (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- lsp-plugins <https://gist.github.com/84c620d3613146e58ec315fa5f99eafa>
- matomo <https://gist.github.com/b0c9dfd03d279cfef86dc78c0214a305>
- matomo-beta <https://gist.github.com/6a599dd0f0c18ae0074e7417a78a9bc9>
- nagios <https://gist.github.com/f759c2fd8389afc80d0dcd637aea5c43>
- nextcloud-news-updater <https://gist.github.com/518f0367d6982eb69247a669cb409971>
- phoronix-test-suite <https://gist.github.com/562fc12b3293ef1860fa8e8321f7adf8>
- php73 <https://gist.github.com/4ee1e3742ee50ce3efb2bcf4688e39bf>
- php73Packages.box <https://gist.github.com/ad9078b0f8819d81ccc5b29481200d98>
- php73Packages.composer <https://gist.github.com/7c02942017cf958e28f7e40c00cefdf4>
- php73Packages.composer1 <https://gist.github.com/5ec5dc1719aaa85e88cdc8a4965a4ec2>
- php73Packages.deployer <https://gist.github.com/1188e241132c91770a5a33cd27521a1b>
- php73Packages.php-cs-fixer <https://gist.github.com/dc6cbd372799c1262bbe430655c7924f>
- php73Packages.php-parallel-lint <https://gist.github.com/2a2a1ead502de15708ce488537bde9ed>
- php73Packages.phpcbf <https://gist.github.com/f3c237af46fd9ebbd575f03cfc6561b3>
- php73Packages.phpcs <https://gist.github.com/8eb392998ccf29f57ff0926a24d25ed5>
- php73Packages.phpstan <https://gist.github.com/b1a9c3cca7f7996f3a03bcf479b0d1e2>
- php73Packages.psalm <https://gist.github.com/6ae568a55c7effc6e3c9818f5b2281f8>
- php73Packages.psysh <https://gist.github.com/65539059ab8ff11ba1f869f5b484fa75>
- php74Packages.box <https://gist.github.com/56b7e391b7188985f271cb57d52e88cb>
- php74Packages.composer <https://gist.github.com/7bcfdaa95eb52cec277a50216d9f404d>
- php74Packages.composer1 <https://gist.github.com/07fd69be706dc4eec9efd4b635cddafe>
- php74Packages.deployer <https://gist.github.com/8f1e314fa72f5591585e1d5846105532>
- php74Packages.php-cs-fixer <https://gist.github.com/69e268c639f90af77ba3d153e1e735f2>
- php74Packages.php-parallel-lint <https://gist.github.com/00601ae60767bd7de9cf71c876242838>
- php74Packages.phpcbf <https://gist.github.com/c8e55c4975605d9bf211aa4ee611c8ec>
- php74Packages.phpcs <https://gist.github.com/d9d793b37b0b9a81eab29560e6fbfe95>
- php74Packages.phpmd <https://gist.github.com/f41c7be1d87c59a3161a1c52768fd25a>
- php74Packages.phpstan <https://gist.github.com/38334fe7509d4c4109230f9a35125292>
- php74Packages.psalm <https://gist.github.com/ad366e581506a10732718e183e61b3ff>
- php74Packages.psysh <https://gist.github.com/5f12f0b39ea0f2bfd3c5416a0c463f28>
- pulseeffects-legacy <https://gist.github.com/8583a6748bfbaeaa52f9d128fef645ca>
- pulseeffects-pw <https://gist.github.com/fedec0221490a79d1337d323dad67945>
- qcachegrind <https://gist.github.com/1c04553609dd6bba96950b0b39a87ea5>
- unit <https://gist.github.com/3fc4aa214f940ea3255a49d9e8f80593>
- wp-cli <https://gist.github.com/c5edb73ceab843f18a796822f35d1b71>
- yle-dl <https://gist.github.com/b17e4c485938f6057bb3b167ca9ed64e>

  3 packages built successfully:

- php73Extensions.iconv
- php74Extensions.iconv
- rss-bridge-cli

  6 suggestions:

- warning: unused-argument

Unused argument: `fetchgit`.
Near pkgs/top-level/php-packages.nix:1:22:
```
  |
1 | { stdenv, lib, pkgs, fetchgit, phpPackage, autoconf, pkg-config, re2c
  |                      ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/top-level/php-packages.nix:240:7:
```
    |
240 |       installPhase = ''
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/top-level/php-packages.nix:313:11:
```
    |
313 |           (fetchpatch {
    |           ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/top-level/php-packages.nix:416:11:
```
    |
416 |           (pkgs.writeText "zend_file_cache_config.patch" ''
    |           ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/top-level/php-packages.nix:345:11:
```
    |
345 |           (fetchpatch {
    |           ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/top-level/php-packages.nix:238:7:
```
    |
238 |       checkPhase = "echo n | make test";
    |       ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124138` at b39ac7cf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libsForQt512.kcachegrind
- libsForQt514.kcachegrind
- pulseeffects-legacy
- pulseeffects-pw

  18 packages failed to build:

- adminer <https://gist.github.com/d7d69552734ae8a62198b59a9f8c54ba>
- php <https://gist.github.com/4c3d66c232c956f9e0fae322fa0d2ed7> (apacheHttpdPackages.php ,php74)
- arcanist <https://gist.github.com/0e6504bfa65492e21b03612be2fa41b3>
- bookstack <https://gist.github.com/8e0edb72cdfcc6ee473a620a45f50162>
- drush <https://gist.github.com/3071512242e6d4c4910bf4797885f6a2>
- icingaweb2 <https://gist.github.com/db3fd7b274779413d8d20e477f719000>
- libsForQt5.kcachegrind <https://gist.github.com/f8c43e491cbfff5c138dedbda1de07f7> (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- lsp-plugins <https://gist.github.com/1513b0fb5f93b5119d7618184daf2895>
- matomo <https://gist.github.com/17285a6aaecfb9c9dcf2894cd3f66231>
- matomo-beta <https://gist.github.com/d223dbda96291f1a6216a3ef06af1720>
- nagios <https://gist.github.com/d78f0141f6441bffac934edbc9f6c3de>
- nextcloud-news-updater <https://gist.github.com/de9af549390ec2fa08fea0dc3fe752af>
- phoronix-test-suite <https://gist.github.com/d684009ec18c315afe8110aa08c177be>
- php73 <https://gist.github.com/e8bd8b0f895c70b8a897c66d68fff70f>
- qcachegrind <https://gist.github.com/9072157fb6bda7b8032f99c5a0b93a61>
- unit <https://gist.github.com/b0cbe93adefa6a52d4af51fa7818b884>
- wp-cli <https://gist.github.com/d24c33e0cfa0c424cd919c34c407a640>
- yle-dl <https://gist.github.com/6e3d69c7bfb0484cc1c9650352c6b229>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
