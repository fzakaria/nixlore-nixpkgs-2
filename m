From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php74, php80: 7.4.15 -> 7.4.16, 8.0.2 -> 8.0.3
Date: Thu, 11 Mar 2021 19:41:18 +0000
Message-ID: <115973.c796999377@nixpkgs.nixlore.dev>
In-Reply-To: <115973@nixpkgs.nixlore.dev>
References: <115973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115973#issuecomment-796999377
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115973` at 82734e8c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- libsForQt512.kcachegrind
- pulseeffects-legacy
- pulseeffects-pw

  18 packages built successfully:

- adminer <https://gist.github.com/54486f8af4c3e0d9cc5164de0260ebdb>
- arcanist <https://gist.github.com/da9a78444f61e2839f579a505f32a2f2>
- engelsystem <https://gist.github.com/a313acf5ccdc52b914a3873d4ae733bd>
- icingaweb2 <https://gist.github.com/1e39833914862b88da35d309402c3718>
- libsForQt5.kcachegrind <https://gist.github.com/1c501e6b27a48f410625add49977a17b> (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- libsForQt514.kcachegrind <https://gist.github.com/45ba20d914ee844e8e463d76846d1b59>
- lsp-plugins <https://gist.github.com/6a9acaa7e5c750288fe9d6146fbfb2a0>
- matomo <https://gist.github.com/d28632fb499cbfff957cc062a0b0a900>
- matomo-beta <https://gist.github.com/dbc08795d842304b7e22cf36ffcaccbb>
- nagios <https://gist.github.com/4e440a6cfc617d338bb245e6c68e8d00>
- nextcloud-news-updater <https://gist.github.com/824fb489137d5211b6baf7713be70c15>
- phoronix-test-suite <https://gist.github.com/eb7e6be8cdbf645d69249ce4ddbe1ab0>
- php (php74)
- php80
- qcachegrind <https://gist.github.com/7ce0d440fa6c43eb443a845f85b20bfb>
- unit <https://gist.github.com/491ebab5e0695354728d84ca7332dee7>
- wp-cli
- yle-dl <https://gist.github.com/0fbf13fa3c827945248c5156a0fb055c>

--------

Result of `nixpkgs-review pr 115973` at 82734e8c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- hhvm
- libsForQt512.kcachegrind
- php74Extensions.pcs
- php74Extensions.pthreads
- php74Extensions.v8
- php74Extensions.v8js
- php74Extensions.zmq
- php80Extensions.pcs
- php80Extensions.pthreads
- php80Extensions.v8
- ...

  3 packages failed to build (new failures):

- php80Extensions.apcu_bc <https://gist.github.com/50cf16789e79db5cace9d48294f4d69e>
- php80Extensions.couchbase <https://gist.github.com/244ea8a908864bfb48f20078361dfe08>
- php80Extensions.php_excel <https://gist.github.com/4a10646d278f03936c094128b3ccc1b6>

  4 packages skipped due to time constraints:

- php74Extensions.pdlib
- pulseeffects-legacy
- pulseeffects-pw
- unit

  200 packages built successfully:

- adminer <https://gist.github.com/402d681d5437c2db2d08ebeeeda61e38>
- arcanist <https://gist.github.com/d5ae0ccfacdfb53d110e0a481b9b5f98>
- engelsystem <https://gist.github.com/c180ea66c860d3acc437c20e67ed4843>
- icingaweb2 <https://gist.github.com/f692bb3873d436fcfe4a2adaecc3ec3c>
- libsForQt5.kcachegrind <https://gist.github.com/fb46b3593fa3caf48d77bc9fd2caf9ba> (libsForQt515.kcachegrind ,plasma5Packages.kcachegrind)
- libsForQt514.kcachegrind <https://gist.github.com/8d560a64bcea1fd9d389d24b6f7a71f6>
- lsp-plugins <https://gist.github.com/b171899e482db7764d65196a0e58976e>
- matomo <https://gist.github.com/b436b6849a69a41c61196e39a485ccd9>
- matomo-beta <https://gist.github.com/480eab79a3908b4e44cebe9270599b8b>
- nagios <https://gist.github.com/3a7181cb2d21af6b1f13d05b1c205601>
- nextcloud-news-updater <https://gist.github.com/92d0c2393d75293d0bf8f675bf962b76>
- phoronix-test-suite <https://gist.github.com/8b79e25f2a9653160d23d4f5e176eb97>
- php (php74)
- php74Extensions.apcu <https://gist.github.com/6cb9e37cd925d8c61754a58636748710>
- php74Extensions.apcu_bc <https://gist.github.com/339b77dc7eeb8c7d8bcadf574c375295>
- php74Extensions.ast <https://gist.github.com/28d22b8d816d0210ac52deb29e4a9403>
- php74Extensions.bcmath <https://gist.github.com/0eec362a23aa69a472cdc863a918a1e8>
- php74Extensions.bz2 <https://gist.github.com/21fdf0575d6da56bb1d1d6a782e38506>
- php74Extensions.calendar <https://gist.github.com/0a53c195a414012c183628a94c377901>
- php74Extensions.couchbase <https://gist.github.com/f803371da26e55066dc44f6eda3f7710>
- php74Extensions.ctype <https://gist.github.com/c46e470f7c3b9e265e5fda8cae3cf0ce>
- php74Extensions.curl <https://gist.github.com/bec70893d2dee60d8135220573dfa89e>
- php74Extensions.dba <https://gist.github.com/caf62d864b18b4c18f8f16488bb26dcf>
- php74Extensions.dom <https://gist.github.com/cc48c05e8aab395968028e8cf7cdbb1c>
- php74Extensions.enchant <https://gist.github.com/015aa12ec27a719c88fb75fff047e24c>
- php74Extensions.event <https://gist.github.com/37e6df9bf0f549ee71af22169575a42b>
- php74Extensions.exif <https://gist.github.com/c0b0be92c295d26d1f31b5e95efe6be4>
- php74Extensions.ffi <https://gist.github.com/05ed41ccf9ca4e5d7fe476592502508a>
- php74Extensions.fileinfo <https://gist.github.com/aee350e2b3a08fc707059386df30a28e>
- php74Extensions.filter <https://gist.github.com/d0bd112f711a774efa567ed109591395>
- php74Extensions.ftp <https://gist.github.com/4dbad5ffedfb44485532027538dd866a>
- php74Extensions.gd <https://gist.github.com/8ef54ebdbd555f8ffc8c7815b6fe0f82>
- php74Extensions.gettext <https://gist.github.com/3f7356f1f59f87d981b13ac002571a16>
- php74Extensions.gmp <https://gist.github.com/547ffe5079137ce35bdf09b58535dd47>
- php74Extensions.iconv <https://gist.github.com/a5eef28c4a85b7bba399597137edf747>
- php74Extensions.igbinary <https://gist.github.com/b1b7b01523a9c16c976f4280dec43447>
- php74Extensions.imagick <https://gist.github.com/31deeef4a75a2eb442bcbc2ad015c24b>
- php74Extensions.imap <https://gist.github.com/872b9b448632fe2471aa48ad11e6777f>
- php74Extensions.intl <https://gist.github.com/66e1460e8b4a8253c6c0ec47f5e8bc7a>
- php74Extensions.json <https://gist.github.com/9d24cefc3e98ee11286920162dd6a4d5>
- php74Extensions.ldap <https://gist.github.com/636870c8af93d00299ea7fd3acc5aec4>
- php74Extensions.mailparse <https://gist.github.com/630a3ee272aa3992238837b92e64155b>
- php74Extensions.maxminddb <https://gist.github.com/b7d0f57bccae7a8ae9ee81cda1c1bf8e>
- php74Extensions.mbstring <https://gist.github.com/0f1773842beae19f286ebcdc40ef2e0b>
- php74Extensions.memcached <https://gist.github.com/0602cf74245c5fc0c40d4980f00ff191>
- php74Extensions.mongodb <https://gist.github.com/39424184f00e82ed08e5d6b74dfb21a7>
- php74Extensions.mysqli <https://gist.github.com/a20e16d544fe3108540fbf0acc1974cb>
- php74Extensions.mysqlnd <https://gist.github.com/dcb72a86756a58f558870ee0498b8002>
- php74Extensions.oci8 <https://gist.github.com/300f81a6d1ea4ad1cbe36ca4b50827fd>
- php74Extensions.opcache <https://gist.github.com/12fdd1cb2af8aff1af3a50f0d7e86360>
- php74Extensions.openssl <https://gist.github.com/3b7f126d11794a6db3a9ac3c54bec832>
- php74Extensions.pcntl <https://gist.github.com/a774e50856f8a13679deff4130d073ce>
- php74Extensions.pcov <https://gist.github.com/4541e2c09229aa2d03fcd2336bb6490b>
- php74Extensions.pdo <https://gist.github.com/823ab96b6415bdb075e8296f079f5498>
- php74Extensions.pdo_dblib <https://gist.github.com/dcc96f418adfc6ceaec5162ddb86bf90>
- php74Extensions.pdo_mysql <https://gist.github.com/129491b336dcafae225ce47c66d4e39d>
- php74Extensions.pdo_oci <https://gist.github.com/72833b6412863cdea0659e0d5bb3337a>
- php74Extensions.pdo_odbc <https://gist.github.com/cb8074ce0f8887236a8cf08ef94f5823>
- php74Extensions.pdo_pgsql <https://gist.github.com/a8b0dcd86a29806aa48a266c4dfabb6d>
- php74Extensions.pdo_sqlite <https://gist.github.com/202d7fd98fe4c4a5c89ba52a29da7fcb>
- php74Extensions.pdo_sqlsrv <https://gist.github.com/bcda5603569928eedcc6caf3fbe17369>
- php74Extensions.pgsql <https://gist.github.com/2cfc53180161dcc543295ce0bea169ce>
- php74Extensions.php_excel <https://gist.github.com/2ee4182c66430f52a5c3df447a2e79e8>
- php74Extensions.pinba <https://gist.github.com/400dd67e06fee64e1de6662c074e3462>
- php74Extensions.posix <https://gist.github.com/999d68d6e815dcb0bc6a0682f689d3c0>
- php74Extensions.protobuf <https://gist.github.com/6429a99ac5e6af415a882fc928a08131>
- php74Extensions.pspell <https://gist.github.com/a89ac1ef17795bd8b529b84e291977a6>
- php74Extensions.rdkafka <https://gist.github.com/4dd3b902bfe5a71d78b89ecf11937200>
- php74Extensions.readline <https://gist.github.com/46d9f9de393af3cb37434c4c183fc1b6>
- php74Extensions.redis <https://gist.github.com/3920612d9450ed32b083df1e5d6ea6a4>
- php74Extensions.session <https://gist.github.com/b484c8e1ebbe2184d08b7358acf1909a>
- php74Extensions.shmop <https://gist.github.com/ed2c81301d8c0e2309baddb3c1832fc7>
- php74Extensions.simplexml <https://gist.github.com/015c5ee31b312b4b58103cf9d47c6839>
- php74Extensions.smbclient <https://gist.github.com/507b81600755610e991b51e3c4c9dfc1>
- php74Extensions.snmp <https://gist.github.com/8139013a328b867ec3ce49dc287bd2d8>
- php74Extensions.soap <https://gist.github.com/6a0c52a91e493cad9c6a495b58b5256f>
- php74Extensions.sockets <https://gist.github.com/18b501f5c717a72b43e8f73da33a4047>
- php74Extensions.sodium <https://gist.github.com/81755168a5bd40108f506a479b3d7eef>
- php74Extensions.sqlite3 <https://gist.github.com/5752e19ea62445cf8a5818e128ba389a>
- php74Extensions.sqlsrv <https://gist.github.com/d12d698778032274901fe8e4e0a416cd>
- php74Extensions.sysvmsg <https://gist.github.com/5e28eab131cdbb1d586745ced05dbe44>
- php74Extensions.sysvsem <https://gist.github.com/77b7c288cbb5aad0d020fb6f9a574ea1>
- php74Extensions.sysvshm <https://gist.github.com/bf0b5dc033eb1d5643577dd7a6d863ce>
- php74Extensions.tidy <https://gist.github.com/c273f3a4e0f95e3224867cf180686e6a>
- php74Extensions.tokenizer <https://gist.github.com/ff6dcbb661f629caa1acbf59b74d1273>
- php74Extensions.xdebug <https://gist.github.com/41cdd03946ca32818e732d049230f77f>
- php74Extensions.xml <https://gist.github.com/c88c8db6fe6d3ed87bd7cfd562337e54>
- php74Extensions.xmlreader <https://gist.github.com/46c605ae2bb6c3d802cc36f9f14ec697>
- php74Extensions.xmlrpc <https://gist.github.com/e5e2b1e5b9b8a2471e0242ab2b742718>
- php74Extensions.xmlwriter <https://gist.github.com/52cd627ddff2ccb1c03d133f99ce795b>
- php74Extensions.xsl <https://gist.github.com/30c6bd28431c3ea64a513679f1e36f3a>
- php74Extensions.yaml <https://gist.github.com/3caec09c7e4931b6e3f28f541ec7a64e>
- php74Extensions.zend_test <https://gist.github.com/b20ca472cf9430c6711862b64df7a668>
- php74Extensions.zip <https://gist.github.com/fd2247611e89caecb45f0fc2ed8247f5>
- php74Extensions.zlib <https://gist.github.com/b9a7c13f2e02903cac9f42aaa7b14444>
- php74Packages.box <https://gist.github.com/4dbfca6c4170d610607dd835f851f1f7>
- php74Packages.composer <https://gist.github.com/011c7cec90c8bd8399e7c91c6026320b>
- php74Packages.composer1 <https://gist.github.com/a7c03b3cb05cadfbc9bb245908c76586>
- php74Packages.php-cs-fixer <https://gist.github.com/6c08e9cdc6d52b13fff5b5cf8112c057>
- php74Packages.php-parallel-lint <https://gist.github.com/884ca06f970a26aff29533c224a63a42>
- php74Packages.phpcbf <https://gist.github.com/236e5f9a7c7a51c345a5e0a6f5cdea15>
- php74Packages.phpcs <https://gist.github.com/07dd8d9b767c24c9878cfa30e2b4ffac>
- php74Packages.phpmd <https://gist.github.com/b42342a69a07866638e72e3d7af7d9dc>
- php74Packages.phpstan <https://gist.github.com/afd714f70c8af8f4d428bd44beb891df>
- php74Packages.psalm <https://gist.github.com/7d8713a7c413dbe1a283b660c57d8f0d>
- php74Packages.psysh <https://gist.github.com/5bf47055b3ef0cd271ec6680062bbcfd>
- php80
- php80Extensions.apcu <https://gist.github.com/aab89f1e6fa80e0cdb9a57eeb4ea90a7>
- php80Extensions.ast <https://gist.github.com/450f13b109510bf50916aa22a2e3ff58>
- php80Extensions.bcmath <https://gist.github.com/8663bfd4498de602ad0248a06a3ab0ab>
- php80Extensions.bz2 <https://gist.github.com/a704f622e196eeb412f9e7046a29579e>
- php80Extensions.calendar <https://gist.github.com/8ff92f5578990a920b2d466cf13bb5dc>
- php80Extensions.ctype <https://gist.github.com/b71fd8e4aa30c06157c25180c7ed5899>
- php80Extensions.curl <https://gist.github.com/cbaefe18083e3cdc0f99440ee3bed98d>
- php80Extensions.dba <https://gist.github.com/c05e083928aae685ce42b99e093f572c>
- php80Extensions.dom <https://gist.github.com/963ff7a15dc53bac35801b782928252d>
- php80Extensions.enchant <https://gist.github.com/44c1b0eb49c44222f6f11e42820d2d76>
- php80Extensions.event <https://gist.github.com/19f5157462257f8ed615fdb184f1937a>
- php80Extensions.exif <https://gist.github.com/2c5ff5c5a2af568daca4f3d0bde7078c>
- php80Extensions.ffi <https://gist.github.com/39dec611418c5faf724fd45a8787feed>
- php80Extensions.fileinfo <https://gist.github.com/8a13b591dfde797b03e35b2d04d5e3fc>
- php80Extensions.filter <https://gist.github.com/105101bbc955c3e72df463fd3fd43a50>
- php80Extensions.ftp <https://gist.github.com/9925b490c3777abc7b4c88d74c426d5d>
- php80Extensions.gd <https://gist.github.com/e7104ec2ddbdd9c66a6bc6957d3daa37>
- php80Extensions.gettext <https://gist.github.com/cc2e1df7b8ac76642aa6a34789b7bf1b>
- php80Extensions.gmp <https://gist.github.com/cd5fe83425d4456cee5c1f3a6e2db2e6>
- php80Extensions.iconv <https://gist.github.com/ec6ff43a40de0fae0fd1c3f733bae063>
- php80Extensions.igbinary <https://gist.github.com/e6accc3d67247a2ee408b0492999eb70>
- php80Extensions.imagick <https://gist.github.com/6e9bb19ae1249a4af1bd8ca0cebf4b95>
- php80Extensions.imap <https://gist.github.com/7e233cbabd022122710524a1b4f5d156>
- php80Extensions.intl <https://gist.github.com/95824c4a5ad6226bd7b98318a338123d>
- php80Extensions.ldap <https://gist.github.com/84861376ece59cc4233c122bb7797f64>
- php80Extensions.mailparse <https://gist.github.com/3e55de7d99c04e21187900cebd5c3071>
- php80Extensions.maxminddb <https://gist.github.com/5bf8cf33d012a5d1ddccbe537e5de2dc>
- php80Extensions.mbstring <https://gist.github.com/cee2d7db5305f2b7c8773e7550c4627a>
- php80Extensions.memcached <https://gist.github.com/1cb0d214a1a0262fd7764518ef3b2155>
- php80Extensions.mongodb <https://gist.github.com/05c75633eece3c444235abeb8a0d14c1>
- php80Extensions.mysqli <https://gist.github.com/2298331c06c2919c0432c6c71d9b4d86>
- php80Extensions.mysqlnd <https://gist.github.com/b2a3cb3587aa64dc45bacb1963f039ce>
- php80Extensions.oci8 <https://gist.github.com/2278e5d83d2c9e272bf986a5b1880203>
- php80Extensions.opcache <https://gist.github.com/b2c5063bf6609c0f5a53184361277915>
- php80Extensions.openssl <https://gist.github.com/985b22a96e6c65d8de41780e23f7ee7c>
- php80Extensions.pcntl <https://gist.github.com/a952e692db708220b9827d72762f1f74>
- php80Extensions.pcov <https://gist.github.com/ff07c23697c196e1c8225c509643ed60>
- php80Extensions.pdlib <https://gist.github.com/af806fb9cea3444932455736af4ab4f6>
- php80Extensions.pdo <https://gist.github.com/2d416e2b06e53ca689049853b62b656d>
- php80Extensions.pdo_dblib <https://gist.github.com/503d9ef77fed0c98e6c37a903c199bd8>
- php80Extensions.pdo_mysql <https://gist.github.com/f72062ec99a8ae2475076b7d798ea69c>
- php80Extensions.pdo_oci <https://gist.github.com/ba16d7296182e46fd77dadfd414818b7>
- php80Extensions.pdo_odbc <https://gist.github.com/a72bf8fdafe70dfe7da8225a824786ad>
- php80Extensions.pdo_pgsql <https://gist.github.com/6f9631ccb9428e67541ee175c4198fab>
- php80Extensions.pdo_sqlite <https://gist.github.com/48e84ccba2fa21f4eed348cf4650d20d>
- php80Extensions.pdo_sqlsrv <https://gist.github.com/513631aa35536d62c9836486e9f8ff65>
- php80Extensions.pgsql <https://gist.github.com/a0332633291d18897f937f64fcc194e3>
- php80Extensions.pinba <https://gist.github.com/e4385c71ae4d56c0fd32545465e98ae5>
- php80Extensions.posix <https://gist.github.com/971152b8f1066463bdb5164b303e7208>
- php80Extensions.protobuf <https://gist.github.com/bed6ced526c87e0bcf71d17f81e5c323>
- php80Extensions.pspell <https://gist.github.com/c9d0c31603adb3dbb6587465be861501>
- php80Extensions.rdkafka <https://gist.github.com/a947ec7231d74b9594fdb460d805c065>
- php80Extensions.readline <https://gist.github.com/26fdfb82df670332f5188c8d7aba4a04>
- php80Extensions.redis <https://gist.github.com/7d3ce969967c9589607a9a19e4eee421>
- php80Extensions.session <https://gist.github.com/d154d3c970b10be6c25425e6d8b401f5>
- php80Extensions.shmop <https://gist.github.com/e3748c2c32fdb7e697b9210c54e2e35d>
- php80Extensions.simplexml <https://gist.github.com/039db078af7effe401e61445c7a2d1ec>
- php80Extensions.smbclient <https://gist.github.com/3e7b38b23434e74d24da1d6b4d986d6b>
- php80Extensions.snmp <https://gist.github.com/6e9e2c498821333d72f5f30e03c7a06c>
- php80Extensions.soap <https://gist.github.com/1bdc886f26a731b5d6df05e1c3ec60b6>
- php80Extensions.sockets <https://gist.github.com/2053d48bd0cee7a2d84cc60e9158e8e0>
- php80Extensions.sodium <https://gist.github.com/c49ba9205aeedd36dec64e310cb283f8>
- php80Extensions.sqlite3 <https://gist.github.com/27d8961384afe2cf93335e5c1b474fea>
- php80Extensions.sqlsrv <https://gist.github.com/03353cffae13c717c9cd0c4b7085c6e1>
- php80Extensions.sysvmsg <https://gist.github.com/819548d0633344ed287662f44a848e52>
- php80Extensions.sysvsem <https://gist.github.com/b75cbc85499938dfde78f4401374b904>
- php80Extensions.sysvshm <https://gist.github.com/c899867b176af54ed067988af51ebfba>
- php80Extensions.tidy <https://gist.github.com/de4bf3b9873e09abb7062c7fab6fe89e>
- php80Extensions.tokenizer <https://gist.github.com/42e91788371db42f81b58b99656d5a77>
- php80Extensions.xdebug <https://gist.github.com/5af8b5917813be03dc719af1c376e808>
- php80Extensions.xml <https://gist.github.com/4558c7c5c03c4e838a556ff365b6be36>
- php80Extensions.xmlreader <https://gist.github.com/550348fcf3528629c3c341b7934d1648>
- php80Extensions.xmlwriter <https://gist.github.com/de1613dae5251e8a1241ef8bc2f5bab5>
- php80Extensions.xsl <https://gist.github.com/a059c6e72d1b5ef438978a20799901a1>
- php80Extensions.yaml <https://gist.github.com/ee00edfaed3c87b67ecb63df1504f584>
- php80Extensions.zend_test <https://gist.github.com/21093dee9112a278f198ed0cc3ed7509>
- php80Extensions.zip <https://gist.github.com/6df1ade134c95819da451cf8878450b3>
- php80Extensions.zlib <https://gist.github.com/864c0b024c98327ebfe846259ea650c3>
- php80Packages.box <https://gist.github.com/d23d47471b0637cdeefd7066c5c071f9>
- php80Packages.composer <https://gist.github.com/c14c657e68629f555cb5b8b65c580280>
- php80Packages.composer1 <https://gist.github.com/d6943508c4dfa06d83df58111afcc535>
- php80Packages.php-cs-fixer <https://gist.github.com/79bd5cdf04c3347c90624691641e5990>
- php80Packages.php-parallel-lint <https://gist.github.com/f2c55dc5cf0c14868b75103822c6de08>
- php80Packages.phpcbf <https://gist.github.com/f8ab420da1c5f75e1d91706e632c1970>
- php80Packages.phpcs <https://gist.github.com/8bb5fd08d59343293eb1eba42f6a37a8>
- php80Packages.phpmd <https://gist.github.com/5c0566b4a96a49c4fe91c587ca0c9d27>
- php80Packages.phpstan <https://gist.github.com/f48a8f8875621f2a0ec6f7e6cbdc9ed2>
- php80Packages.psalm <https://gist.github.com/f5380bd0e9668b0452f756b2f51cec25>
- php80Packages.psysh <https://gist.github.com/c9c1e03393bfa211198feec824b61de9>
- qcachegrind <https://gist.github.com/6cb4a766c70a96a9f3a52b5157f0b1dc>
- rss-bridge-cli
- wp-cli
- yle-dl <https://gist.github.com/b29e2cffa3badf1af68935942bc48cf6>
