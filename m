From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] php: various fixes
Date: Sat, 27 Feb 2021 21:37:03 +0000
Message-ID: <114592.c787151311@nixpkgs.nixlore.dev>
In-Reply-To: <114592@nixpkgs.nixlore.dev>
References: <114592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114592#issuecomment-787151311
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114592` at b1470493 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- pulseeffects-legacy
- pulseeffects-pw

  1 package failed to build:

- libsForQt512.kcachegrind <https://gist.github.com/307adba5a9816db3886fde465e317d70>

  20 packages built:

- adminer <https://gist.github.com/f29044674980bc5f88b06474d0f9df0f>
- arcanist <https://gist.github.com/fa9674e0464c41828e4a57ec559dfac9>
- drush <https://gist.github.com/80fbcb0c60444c78d406c6f9a2765297>
- engelsystem <https://gist.github.com/6fffacc012f8fe944b19687a10e7c58f>
- icingaweb2 <https://gist.github.com/46944a41181c417be5bf2236e6aee3d0>
- libsForQt5.kcachegrind <https://gist.github.com/18d271d041a934704f23d6d038e4fefa> (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- libsForQt514.kcachegrind <https://gist.github.com/05ef648ad22faaa250760ff7d0e593d1>
- lsp-plugins <https://gist.github.com/2be1360f87b4a426bfe6114894bef7b8>
- matomo <https://gist.github.com/03ec62de9529ae6b2371aa9b813c05ba>
- matomo-beta <https://gist.github.com/d6c3ab6478f4613805f2647593d40bb5>
- nagios <https://gist.github.com/3622de96295b54ea20482c7d01882a07>
- nextcloud-news-updater <https://gist.github.com/1ec6406eff6b8a7a617ed840a0bbb34e>
- phoronix-test-suite <https://gist.github.com/026d54c6d12306b1e429a7bde0f5f39c>
- php (php74)
- php73
- php80
- qcachegrind <https://gist.github.com/3f6d134e5de4624e4d84d9ddf0fc245b>
- unit <https://gist.github.com/6985d49788f9a975c1b185bd9cf944f5>
- wp-cli
- yle-dl <https://gist.github.com/36e6d7959d9fdc8045a75efd01a7056b>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/php/generic.nix:260:23:
```
    |
260 |           patches = [ ./fix-paths-php7.patch ] ++ extraPatches;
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

Result of `nixpkgs-review pr 114592` at b1470493 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- hhvm
- php73Extensions.pcs
- php73Extensions.v8
- php73Extensions.v8js
- php73Extensions.zmq
- php73Packages.phpmd
- php74Extensions.pcs
- php74Extensions.pthreads
- php74Extensions.v8
- php74Extensions.v8js
- php74Extensions.zmq
- php80Extensions.pcs
- php80Extensions.pthreads
- php80Extensions.v8
- php80Extensions.v8js
- php80Extensions.zmq

  4 packages failed to build:

- libsForQt512.kcachegrind <https://gist.github.com/049d0e578d6396b43e6fc80d1d355d8e>
- php80Extensions.apcu_bc <https://gist.github.com/9681679408d8b6c30679ea120e0e0014>
- php80Extensions.couchbase <https://gist.github.com/8c60007ce331687949cb7b7b023df461>
- php80Extensions.php_excel <https://gist.github.com/a3e8d924ebe690aae617b85b2f6b67aa>

  128 packages built:

- adminer <https://gist.github.com/bdf100d41d52210c8db15978f73555af>
- arcanist <https://gist.github.com/2097d93fe2bffe6c0ff477e7b5731d7d>
- drush <https://gist.github.com/65f641443162353032a514f77d675099>
- engelsystem <https://gist.github.com/78fcc41c6285932453ed2fc5d871bad5>
- icingaweb2 <https://gist.github.com/133ead4f14dd9f4d6daf4338fe24fc4d>
- libsForQt5.kcachegrind <https://gist.github.com/f298c499800a9a86730982e71699e6ac> (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- libsForQt514.kcachegrind <https://gist.github.com/8c89f8066b649ec4ac5fde2040b0b2e7>
- lsp-plugins <https://gist.github.com/688f791c6a1365d15f19cd0e080aacb4>
- matomo <https://gist.github.com/c71b3da6222f849d33ecbe356d55a5ae>
- matomo-beta <https://gist.github.com/b73a75c87e3e28b3047ad6c9b009d9e9>
- nagios <https://gist.github.com/f50cfff0d0697f41edcbc4bf93ae6509>
- nextcloud-news-updater <https://gist.github.com/21aa4a03cd88add365de1f3625899665>
- phoronix-test-suite <https://gist.github.com/dcaada450af7331b6609a5e072a5e3e2>
- php (php74)
- php73
- php73Extensions.apcu <https://gist.github.com/a8d11fde09c2d6d0c6f653282a09230c>
- php73Extensions.apcu_bc <https://gist.github.com/3a3512ead07563b048c6b3a985085dbc>
- php73Extensions.ast <https://gist.github.com/76925b822c41a9d7d9d4d0058aad1f44>
- php73Extensions.couchbase <https://gist.github.com/c838added32b03babeb6af11746700fc>
- php73Extensions.event <https://gist.github.com/49a985cb437f122dd2a75b4271cfc92f>
- php73Extensions.igbinary <https://gist.github.com/1531917bb3c5d101e8e7415058c4ea04>
- php73Extensions.imagick <https://gist.github.com/df86b9b910a902d80e27dba4ee656041>
- php73Extensions.mailparse <https://gist.github.com/9d415ff38d1837603d13208864159374>
- php73Extensions.maxminddb <https://gist.github.com/483b2c98e12f17545fdee7c27df2a6d5>
- php73Extensions.memcached <https://gist.github.com/b2049657bd05db8365eb9c2b1e633471>
- php73Extensions.mongodb <https://gist.github.com/248bfc893f619db04f4671ede84a6cfd>
- php73Extensions.oci8 <https://gist.github.com/361284491f8c836644529c4e327deaaa>
- php73Extensions.pcov <https://gist.github.com/6ebc5b63ca757f505e6405a3d1bdd1bd>
- php73Extensions.pdlib <https://gist.github.com/b40b3c6c5a27a303f41aa44bbe894d9e>
- php73Extensions.pdo_oci <https://gist.github.com/a68dd1fc4e2bd9114ea402053b6e5351>
- php73Extensions.pdo_sqlsrv <https://gist.github.com/d6922f109eeb4393a89b71fa3d5c9aa3>
- php73Extensions.php_excel <https://gist.github.com/7c0cc3ce547ad0b54ccdb124ac34feb0>
- php73Extensions.pinba <https://gist.github.com/7ab84c25d2ad742ca0e3925dca37c706>
- php73Extensions.protobuf <https://gist.github.com/b994883839784169e5e2f910bdec667a>
- php73Extensions.pthreads <https://gist.github.com/64ed34798a501bac82b16dee15287cf7>
- php73Extensions.rdkafka <https://gist.github.com/44c6753b6981bbcc7c9f92bc3b71c2e5>
- php73Extensions.redis <https://gist.github.com/44deae1850016089ecb9f525be898c0d>
- php73Extensions.smbclient <https://gist.github.com/3fd120a921eaf764e29b05f23e0f783b>
- php73Extensions.sqlsrv <https://gist.github.com/1362b15f7ef7a2003b85e29cfcb413a7>
- php73Extensions.xdebug <https://gist.github.com/76589b47ba06743f13bf66ba134d8031>
- php73Extensions.yaml <https://gist.github.com/282565f2129c02015d507cd8dce096a3>
- php73Packages.box <https://gist.github.com/680852afa72643428c2045365973ef35>
- php73Packages.composer <https://gist.github.com/6b8aced53363bec66413bf3ab390469b>
- php73Packages.composer1 <https://gist.github.com/108b9a1b5b834907f9aad39e948dc1a6>
- php73Packages.php-cs-fixer <https://gist.github.com/e24dc04cc6f65c30ab80422674e6ced6>
- php73Packages.php-parallel-lint <https://gist.github.com/b150f45cafb90cd29ddaa6a8913f5432>
- php73Packages.phpcbf <https://gist.github.com/0426be25c48847690a30500c82ac0324>
- php73Packages.phpcs <https://gist.github.com/67f574fad23ead4762c669facc228b58>
- php73Packages.phpstan <https://gist.github.com/e738452ed4814705581d6bf68c396531>
- php73Packages.psalm <https://gist.github.com/d155305020d9d04825777cc87c473870>
- php73Packages.psysh <https://gist.github.com/37636907bccf83ef1c557d149b3f4e59>
- php74Extensions.apcu <https://gist.github.com/8db6c52a3026fa2dd4dcc8989ebf5a30>
- php74Extensions.apcu_bc <https://gist.github.com/8f8cd26911a96b29ec1f45da1b1f749a>
- php74Extensions.ast <https://gist.github.com/3d0a69be7f06b611090a4296f1b0650c>
- php74Extensions.couchbase <https://gist.github.com/4261cbb6349450a256cf46e72155950a>
- php74Extensions.event <https://gist.github.com/a9943282713f9b347200842a57347348>
- php74Extensions.igbinary <https://gist.github.com/f82bcd5a522fd8c2a8024b4c81ddb1c9>
- php74Extensions.imagick <https://gist.github.com/4fb40b23ae9407200c01ac780e435d8d>
- php74Extensions.mailparse <https://gist.github.com/7f9debe30e796bef3386130726c1fcfd>
- php74Extensions.maxminddb <https://gist.github.com/957771af53b09471164372c7d11b2232>
- php74Extensions.memcached <https://gist.github.com/3dfc3d81ab2ac8a17869722530a654b2>
- php74Extensions.mongodb <https://gist.github.com/cf400d3e10be0dc02f955a65afdeec55>
- php74Extensions.oci8 <https://gist.github.com/95ebb3666b9860ace2b865530530cec0>
- php74Extensions.pcov <https://gist.github.com/5da98c2ca701f0bcb3fa2b96be3c1520>
- php74Extensions.pdlib <https://gist.github.com/782ff71146e9871c33d01f021dd28ab2>
- php74Extensions.pdo_oci <https://gist.github.com/81336783daf412a4b5c3449c965b39f3>
- php74Extensions.pdo_sqlsrv <https://gist.github.com/142cb1446b4515a2f311e395fbeac8ee>
- php74Extensions.php_excel <https://gist.github.com/6d13d99d24439e0104cfd4494c193131>
- php74Extensions.pinba <https://gist.github.com/343eaeb9d5c4feef07098ef7da4debcf>
- php74Extensions.protobuf <https://gist.github.com/7abdf3ce62ab4cca3dfd3cc89217e62a>
- php74Extensions.rdkafka <https://gist.github.com/d1472fcfbf72b95116e676e3def1749a>
- php74Extensions.redis <https://gist.github.com/a1075421a8050e398e13cda09354ea3a>
- php74Extensions.smbclient <https://gist.github.com/872d1877fc497a38bd12d8923a6e2d8f>
- php74Extensions.sqlsrv <https://gist.github.com/71b944fba14e399b7f9729a940231389>
- php74Extensions.xdebug <https://gist.github.com/9b747c95a1509fe324e62bbdd1f604e0>
- php74Extensions.yaml <https://gist.github.com/02cb02d92f60ee2efacc4382c5c446a3>
- php74Packages.box <https://gist.github.com/a0b38f3bce11f9c4421fe10b8a51436e>
- php74Packages.composer <https://gist.github.com/2ee0cbcd80145e32c92b3b95c639af52>
- php74Packages.composer1 <https://gist.github.com/006c560dd0030fafa8f76de5532998f6>
- php74Packages.php-cs-fixer <https://gist.github.com/a6a91baf3312e1b8026dbf6584df9c06>
- php74Packages.php-parallel-lint <https://gist.github.com/a7102ba3181fcf05d23dbb2263e8ca0d>
- php74Packages.phpcbf <https://gist.github.com/965795623977015e3066e2f8d458b552>
- php74Packages.phpcs <https://gist.github.com/33c4419601efd6a019135426a9453c3f>
- php74Packages.phpmd <https://gist.github.com/1924d5dd49159ea84820962e968a933f>
- php74Packages.phpstan <https://gist.github.com/ee0bdddaff18ee713a562cc9ba640693>
- php74Packages.psalm <https://gist.github.com/f6acce91cc7744e57f95e87979ec11ef>
- php74Packages.psysh <https://gist.github.com/1304c2d8d89a1ac1c0a4ae68e0f33c0d>
- php80
- php80Extensions.apcu <https://gist.github.com/9bc38b2d8e5283fa88eef9c1696652dc>
- php80Extensions.ast <https://gist.github.com/6979fe98c910ac7e763b5d90116c484a>
- php80Extensions.event <https://gist.github.com/29851c7d836138c1a7a31d65f745f562>
- php80Extensions.igbinary <https://gist.github.com/8445de376aa3752e35adffb2706aa04d>
- php80Extensions.imagick <https://gist.github.com/6dfb1b33171f944589198f67ae0c6a90>
- php80Extensions.mailparse <https://gist.github.com/743bbc0077695805b5cf64cb5e5ae8a3>
- php80Extensions.maxminddb <https://gist.github.com/2989d094feddf816efb0729d977ad4f2>
- php80Extensions.memcached <https://gist.github.com/3e0bfd4ad88b6c3fe17a4b6e34a96570>
- php80Extensions.mongodb <https://gist.github.com/6afcfef530cb13b62b6e3140439cd387>
- php80Extensions.oci8 <https://gist.github.com/6b7d5171e6230769d35bb533feb02f99>
- php80Extensions.pcov <https://gist.github.com/572639c91f5df9a39f689741347de400>
- php80Extensions.pdlib <https://gist.github.com/86799d2dc334e1237369c293b5faa28e>
- php80Extensions.pdo_oci <https://gist.github.com/6a98bf091971ee2ace71b2b68fe35691>
- php80Extensions.pdo_sqlsrv <https://gist.github.com/8883d7baf7d2a51207b9cb6b64b0ea3e>
- php80Extensions.pinba <https://gist.github.com/328266c03a8d87f2ea3fb0e1f91acf17>
- php80Extensions.protobuf <https://gist.github.com/889d103be19bbe6b996d6c4dd9c5052c>
- php80Extensions.rdkafka <https://gist.github.com/31bca4bbe678a4dd9a50029083501790>
- php80Extensions.redis <https://gist.github.com/cb2ab2bd87d86320ee0f6c392e803565>
- php80Extensions.smbclient <https://gist.github.com/3493cc2827ea25e85a6c10cd100772b3>
- php80Extensions.sqlsrv <https://gist.github.com/7a2ca589f7396757322e3247c94e089e>
- php80Extensions.xdebug <https://gist.github.com/c72bedab1801d21f3b02741e621011a5>
- php80Extensions.yaml <https://gist.github.com/fdc1851f6fec1e0da6d430a495c36d5e>
- php80Packages.box <https://gist.github.com/6cae5f6e6ed0edeaa25933e1e95ed932>
- php80Packages.composer <https://gist.github.com/66cfd09c5a1e8563b0b27d59750c3fc2>
- php80Packages.composer1 <https://gist.github.com/948ab84b9c7bbc15f4ae86b0ace4d4ba>
- php80Packages.php-cs-fixer <https://gist.github.com/93a36876d872682b34fd7a85a2394730>
- php80Packages.php-parallel-lint <https://gist.github.com/7a38477faf276709bcd504bc224d2328>
- php80Packages.phpcbf <https://gist.github.com/edd047c6c388363bdfbe1525cb29043a>
- php80Packages.phpcs <https://gist.github.com/eac787e12b12550c494e0999320ca4be>
- php80Packages.phpmd <https://gist.github.com/9d6af1a3bf2b2c624b511cd2e92f7e10>
- php80Packages.phpstan <https://gist.github.com/a000fbd74833ae782e2012cefdf2eaed>
- php80Packages.psalm <https://gist.github.com/bc485d5b0fbe3e8b816e508de7653b45>
- php80Packages.psysh
- pulseeffects-legacy
- pulseeffects-pw
- qcachegrind
- rss-bridge-cli
- unit
- wp-cli
- yle-dl

  3 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/top-level/php-packages.nix:120:7:
```
    |
120 |       meta.maintainers = lib.teams.php.members;
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/interpreters/php/generic.nix:260:23:
```
    |
260 |           patches = [ ./fix-paths-php7.patch ] ++ extraPatches;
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
