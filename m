From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] awscli: 1.19.17 -> 1.19.18
Date: Tue, 02 Mar 2021 17:29:35 +0000
Message-ID: <114865.c789078311@nixpkgs.nixlore.dev>
In-Reply-To: <114865@nixpkgs.nixlore.dev>
References: <114865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114865#issuecomment-789078311
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114865` at 7b2c2013 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- mlflow-server
- nixops
- python37Packages.flower
- python38Packages.flower
- python39Packages.flower

  21 packages failed to build:

- awsebcli <https://gist.github.com/4ba5a17864f5ef77f86f02309fbe8bbb>
- home-assistant <https://gist.github.com/ba339c5130ee027056a85a613d539134>
- python37Packages.geopandas <https://gist.github.com/072c1705261890ebc9656aa22ddfeac5>
- python37Packages.osmnx <https://gist.github.com/49f5ec7412fb584040d8ce13b29bf367>
- python37Packages.scrapy <https://gist.github.com/44c4658790e18eba4f6d51b4d77a1778>
- python37Packages.scrapy-deltafetch <https://gist.github.com/78b439116acbc27852f61b100377406e>
- python37Packages.scrapy-fake-useragent <https://gist.github.com/991cad7887d7359a97a6677e2ad507f4>
- python37Packages.scrapy-splash <https://gist.github.com/7dd4690494b10613bd3de393dfa12b59>
- python38Packages.geopandas <https://gist.github.com/a9ffdaf7c081bee8115d5443d6fae382>
- python38Packages.osmnx <https://gist.github.com/101d921b50b5f3725b8c70de2b87411e>
- python38Packages.scrapy <https://gist.github.com/b61d0afece6e149a8e35cb9519d0e180>
- python38Packages.scrapy-deltafetch <https://gist.github.com/a5fd174c622e485126604b11d69bbf5e>
- python38Packages.scrapy-fake-useragent <https://gist.github.com/6ca45181d3ca3e57daf9a6e39c8199d8>
- python38Packages.scrapy-splash <https://gist.github.com/c2eb1155ea8930ef1944dc1ff1a284d7>
- python39Packages.geopandas <https://gist.github.com/118f05a07457d15a6f73df0018403c13>
- python39Packages.osmnx <https://gist.github.com/40383e8844f822018b53ff7e931646a6>
- python39Packages.scrapy <https://gist.github.com/236624eb61db063323b5d83338002d09>
- python39Packages.scrapy-deltafetch <https://gist.github.com/dda8f4596e69a728c57e7e7b7aa005a4>
- python39Packages.scrapy-fake-useragent <https://gist.github.com/d19e45cbfe5dacda1d3ff31bc6bcdf98>
- python39Packages.scrapy-splash <https://gist.github.com/92fb8159159dcc9aba9003dadcefbd21>
- tts <https://gist.github.com/42c8e21d56eb629690e3b4ed090986f6>

  157 packages built:

- aws-adfs <https://gist.github.com/8f27890754ee46d1027e01cb261b69de> (python38Packages.aws-adfs)
- aws-google-auth <https://gist.github.com/6a6b76b42b8fe6e570bfe3f983e54754>
- aws-mfa <https://gist.github.com/b5008845456ed3f83b3939d30a632cbd>
- aws-sam-cli <https://gist.github.com/6be9ea91324c1076c5449e9eda95100b>
- awscli <https://gist.github.com/3f5ac495c7089738e352a245be2983c2>
- awslogs <https://gist.github.com/94bf04864e01335072e645e6ead87150>
- barman <https://gist.github.com/ab81aee12feb187bdcd72167972e4175>
- bash-my-aws <https://gist.github.com/0dc9cec48e6d7551af3b066d12409c54>
- buildbot <https://gist.github.com/475bb29ad1f9eecd9dfbbec9f4f425f2> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/57b39bf4b7aab201be0f1e98c1406824> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/1b021ad2b470c253155cde7501a31833> (python38Packages.buildbot-ui)
- certbot-full
- checkov <https://gist.github.com/b07b0c6c41df4b3136a847533d9a4df2>
- cloud-custodian <https://gist.github.com/e328a97ed5cbc3b414b53c335600fda9>
- credstash <https://gist.github.com/f133eb60c59a1220fee40b547acea987> (python38Packages.credstash)
- deja-dup <https://gist.github.com/9eb429737ba5e492e7ed6a0a9be31ec7>
- duplicity <https://gist.github.com/13f348e62f1ce9d4abc1b081763bc27d>
- duply <https://gist.github.com/e304b81be161d5b66c4f0bb49b08c795>
- dvc-with-remotes <https://gist.github.com/e0ddc5f1595e69e2918970c6ac1b4bc5>
- elasticsearch-curator <https://gist.github.com/bd0d8c54f8a382c02c3e29b1d3c47bdc>
- git-remote-codecommit <https://gist.github.com/c0b7e6b5264a40e58a44a263dd0b2660>
- iceshelf <https://gist.github.com/9b8561980593140e7ef870b582ea3388>
- lexicon <https://gist.github.com/22228967aa55c0ca8358e7a14b2d8423>
- luigi <https://gist.github.com/cd20d8c09607c17349a9cc52c7c343a9>
- mapproxy <https://gist.github.com/80c79e2711a0432d83340e34acb5e6b5>
- python37Packages.aiobotocore <https://gist.github.com/cba9beff0bf0534f2fc0303150da47b4>
- python37Packages.aws-adfs <https://gist.github.com/d7a474f1074a98bc0e1798261ce1b2f9>
- python37Packages.aws-sam-translator <https://gist.github.com/51ee0cc3b0b69d010af80f9d82d728a7>
- python37Packages.aws-xray-sdk <https://gist.github.com/4250eeaf25ab4df61c1484b86852a346>
- python37Packages.boto3 <https://gist.github.com/cbc7253f7074db4875078d15a4eb916d>
- python37Packages.botocore <https://gist.github.com/82b20e9122e64a7b066f1e37ae096850>
- python37Packages.buildbot <https://gist.github.com/e8b946a9e43fbf32bfc1909de13eb897>
- python37Packages.buildbot-full <https://gist.github.com/e2000b17a5188f38f614b3f6abf4e7fb>
- python37Packages.buildbot-ui <https://gist.github.com/67a44bcd5aef1a6438837d06cdb4f2d4>
- python37Packages.cartopy <https://gist.github.com/adf2ae87603255306357f5268c212eb8>
- python37Packages.celery <https://gist.github.com/cac59e69620f2a3201cb3c9202bc04dc>
- python37Packages.certbot-dns-route53 <https://gist.github.com/3869c35042b6ed8ac5308c74fe97577f>
- python37Packages.cfn-lint <https://gist.github.com/322c9ced75bab9a1b3453a2efeab3d18>
- python37Packages.chalice <https://gist.github.com/cd380ae9594436eb7c044fef02afcc81>
- python37Packages.credstash <https://gist.github.com/eb407be04ab1857e410a2466502fc411>
- python37Packages.django-anymail <https://gist.github.com/031f2e6c024458f5350e78f405568ee8>
- python37Packages.django-raster <https://gist.github.com/c29a839bd7b610a810dba028efba5095>
- python37Packages.djmail <https://gist.github.com/e0a304512c70d1d3c6f0fed8e55329ad>
- python37Packages.ec2instanceconnectcli <https://gist.github.com/4d1d3766a7539442c42b43b9a702c004>
- python37Packages.fiona <https://gist.github.com/ab171df8c1f92400502bbaed1fd0ea8f>
- python37Packages.flowlogs_reader <https://gist.github.com/a544102127dbaef9c982bb951075052e>
- python37Packages.fs-s3fs <https://gist.github.com/cb1b40032bb162113d382007beeba7dd>
- python37Packages.gensim <https://gist.github.com/dfad5261b5e3444321198a9ee22b3f43>
- python37Packages.gradient <https://gist.github.com/a13bbcf368acd739a70fb2b7a34446d4>
- python37Packages.hass-nabucasa <https://gist.github.com/a59da5a69ced7c568c9d52f3d032a41b>
- python37Packages.kombu <https://gist.github.com/b3e7d57ff8d1b1cc4dce187858cf9abc>
- python37Packages.labelbox <https://gist.github.com/28ccb11268b832b213b79514ce0f475c>
- python37Packages.mapbox <https://gist.github.com/f06503c4aaa99d0578ac59142ce56f44>
- python37Packages.moto <https://gist.github.com/dcb613858d33bb47005ff1a65a793d23>
- python37Packages.pycognito <https://gist.github.com/c0ac15e1fb175e7f7135aa9c85f6db9b>
- python37Packages.pynamodb <https://gist.github.com/60aa723709faae739dda8ad24c4e0836>
- python37Packages.rasterio <https://gist.github.com/e8be7375b95ed4eec0b7d454f88f237b>
- python37Packages.s3fs <https://gist.github.com/2de768f52808fbaa745955dcde9a85f6>
- python37Packages.s3transfer <https://gist.github.com/925f5c3281cdac4daf1c7d7e1bf72911>
- python37Packages.sagemaker <https://gist.github.com/e9abfa6dd5111acc6342503de80e3589>
- python37Packages.sapi-python-client <https://gist.github.com/f8676f37f544aba5ca4afc1cb273aae7>
- python37Packages.serverlessrepo <https://gist.github.com/583efdfda2f14ab492ba33316f6812ed>
- python37Packages.slack-sdk <https://gist.github.com/b0abe2f3120cdcac47f8c6234959c944>
- python37Packages.slicedimage <https://gist.github.com/7af9cde783b2ef86cee3fe0fc748fd28>
- python37Packages.smart_open <https://gist.github.com/c722c22dde94e7f28bf204b211c920d2>
- python37Packages.snowflake-connector-python <https://gist.github.com/1aca65a1dcaabfad0fc9cd1768d1ed3e>
- python37Packages.snowflake-sqlalchemy <https://gist.github.com/9b48051bf4f554a28fd1de59390f64db>
- python37Packages.tensorboardx <https://gist.github.com/8dfdc53431bff680c181c6e5aa1ac210>
- python37Packages.warrant <https://gist.github.com/dec71ec1a254dfff67d0014ec0963dc0>
- python38Packages.aiobotocore <https://gist.github.com/82e5befcd87f1e46708412944160cca6>
- python38Packages.aws-sam-translator <https://gist.github.com/df2c6182d0a8a6af8e3ba3cc2d91dd41>
- python38Packages.aws-xray-sdk <https://gist.github.com/a02b254fd936321a8ddbe3e15f10d63e>
- python38Packages.boto3 <https://gist.github.com/0a357e3eb5145d279424464e499f8861>
- python38Packages.botocore <https://gist.github.com/8a74128a3f07b83c4d5a817516531a5a>
- python38Packages.cartopy <https://gist.github.com/57e3014e1a490c7ec73b8b71460ec0de>
- python38Packages.celery <https://gist.github.com/40515717fd4d5ce60e7e4f093c1d14a5>
- python38Packages.certbot-dns-route53 <https://gist.github.com/b913cd9c5cc3ddee92339a9059394ab9>
- python38Packages.cfn-lint <https://gist.github.com/61d5fda9dc03631d0e739ea6508962c5>
- python38Packages.chalice <https://gist.github.com/33b844a6cdcd2997a65b0e31aa975ea0>
- python38Packages.django-anymail <https://gist.github.com/2eec265e4b533b8d2a81ccdc0981371e>
- python38Packages.django-raster <https://gist.github.com/8eaeefe44aeee1913d6feb547e19f189>
- python38Packages.djmail <https://gist.github.com/5e16bd7caf94eadceecf8be244ccfa57>
- python38Packages.ec2instanceconnectcli <https://gist.github.com/e726f9755f25a45b1cabef9e4627840f>
- python38Packages.fiona <https://gist.github.com/1f5d5b2e5e7532657c5cdd6eab88213b>
- python38Packages.flowlogs_reader <https://gist.github.com/3de5e212e6cfa0cce0fb04c5ababe227>
- python38Packages.fs-s3fs <https://gist.github.com/620ac91cab7f3f3bc008efcda291299d>
- python38Packages.gensim <https://gist.github.com/c113c9e8d6759ed6601437b5b5500e37>
- python38Packages.gradient <https://gist.github.com/3cece14cd28d36021eceb2229e715a8f>
- python38Packages.hass-nabucasa <https://gist.github.com/e9e791471051013352e5c8b31adae06b>
- python38Packages.kombu <https://gist.github.com/f503433af1f91fcc2ed5d0aec47c2b84>
- python38Packages.labelbox <https://gist.github.com/ed8d327b314c918c7fc91dab599546f3>
- python38Packages.mapbox <https://gist.github.com/2f1bbdfa173b277ce5fe77276022dc30>
- python38Packages.moto <https://gist.github.com/fc731079a6a39df8f5f0a172189ba027>
- python38Packages.pycognito <https://gist.github.com/9b5798cb1bac4db5544794703d0dc284>
- python38Packages.pynamodb <https://gist.github.com/da7e2d916f190f573fc06288f75297eb>
- python38Packages.rasterio <https://gist.github.com/9cdb7b4ada9f0fbe629ed0fd3d279b79>
- python38Packages.s3fs <https://gist.github.com/c12eb5e489eba485dbf01a57ef877acc>
- python38Packages.s3transfer <https://gist.github.com/2a46c556edbb5b9f6e62ef340d456932>
- python38Packages.sagemaker <https://gist.github.com/93bc522728dccd9dd194139022308201>
- python38Packages.sapi-python-client <https://gist.github.com/5e2b91e634268fdde4fd3e9270369efc>
- python38Packages.serverlessrepo <https://gist.github.com/8f58d1c226a1627912c7418bec4c0bbf>
- python38Packages.slack-sdk <https://gist.github.com/ce78a417d60fe1bfb6a6618e2efcae45>
- python38Packages.slicedimage <https://gist.github.com/550abfb401a650339dd5f2fe84e2f9e5>
- python38Packages.smart_open <https://gist.github.com/4302e6ed6c3198b3ceec67e506f83cb4>
- python38Packages.snowflake-connector-python <https://gist.github.com/d5a0e6fc9cf594ea6276b43fc2fa2803>
- python38Packages.snowflake-sqlalchemy <https://gist.github.com/ad9a380cb0ebf84fd8b2ef00359d80db>
- python38Packages.tensorboardx <https://gist.github.com/d5aa16655871c6d9ea52de0d9259e17b>
- python38Packages.warrant <https://gist.github.com/9cf498113bc2ba62a73a9318705939a4>
- python39Packages.aiobotocore <https://gist.github.com/3e55c9a6be00e34c775088a473bee09f>
- python39Packages.aws-adfs <https://gist.github.com/eeab07c20eeb4d5edd841dd29b82b52d>
- python39Packages.aws-sam-translator <https://gist.github.com/4870d834be66cff034d22acd01ac5a8d>
- python39Packages.aws-xray-sdk <https://gist.github.com/71f27e6650b19b1fd21bb6d0bf76a213>
- python39Packages.boto3 <https://gist.github.com/bc741b6e02557d7a27ec868c886083aa>
- python39Packages.botocore <https://gist.github.com/17e6d4e9cd9145bb5bdf7acf57f25fe5>
- python39Packages.cartopy <https://gist.github.com/3b8c4b360ea803157434062ca799ddb1>
- python39Packages.celery <https://gist.github.com/135d3065dceeb2e96b625f0f0ce0af9b>
- python39Packages.certbot-dns-route53 <https://gist.github.com/2946200dae73b0c9d8ea30da80a28674>
- python39Packages.cfn-lint <https://gist.github.com/552228ab0af455f87648d2396695fdd4>
- python39Packages.chalice <https://gist.github.com/b0adf641a6313c763ee1b7d19043fe7e>
- python39Packages.credstash <https://gist.github.com/308c03c32650e2abd0741aec91019fc0>
- python39Packages.django-anymail <https://gist.github.com/1801cd9c456764584af3831c892c9738>
- python39Packages.django-raster <https://gist.github.com/4d7090caf6aaac51b582cdb0931dd785>
- python39Packages.djmail <https://gist.github.com/2374a0d89d1495b5f3ca5c15917da55d>
- python39Packages.ec2instanceconnectcli <https://gist.github.com/6814db103f25ae12e783b00332f477dd>
- python39Packages.fiona <https://gist.github.com/bced2eb043ff0d24267d4f5c12e8300d>
- python39Packages.flowlogs_reader <https://gist.github.com/3a8aa742ef6c7873015376779206449f>
- python39Packages.fs-s3fs <https://gist.github.com/7416924c0824226da4ee293291c062a6>
- python39Packages.hass-nabucasa <https://gist.github.com/413445b74dcf9f333728f95a7e23bc6f>
- python39Packages.kombu <https://gist.github.com/6afdc0aed7e157dfad8c45732558c197>
- python39Packages.mapbox <https://gist.github.com/0ce6e4707acb365ba60027d0fe9850fa>
- python39Packages.moto <https://gist.github.com/29aa07ddea6bbbfd84ad8400348f1374>
- python39Packages.pycognito <https://gist.github.com/f9331e6ff8eea82e1823ae0bfbe64cb1>
- python39Packages.pynamodb <https://gist.github.com/f00d19ba1101c21a58d935f0fcb41d85>
- python39Packages.rasterio <https://gist.github.com/b17f87538bf54ae3cbd22bb0f7b13b59>
- python39Packages.s3fs <https://gist.github.com/1726692e80451798eb976c34e551faa0>
- python39Packages.s3transfer <https://gist.github.com/864301369716c8c6eb5d240e95ecb18b>
- python39Packages.sagemaker <https://gist.github.com/5203bd5328f749cfee8813817286dada>
- python39Packages.sapi-python-client <https://gist.github.com/af77a569b1ff68ac23ec89cb5ea6fce6>
- python39Packages.serverlessrepo <https://gist.github.com/e82d90620944f189e64d5a88bf8602aa>
- python39Packages.slack-sdk <https://gist.github.com/7f1129f0e4da89ad0d945ffa02332e6f>
- python39Packages.slicedimage <https://gist.github.com/a68e914b288985b8d2d752c74ca6eefe>
- python39Packages.tensorboardx <https://gist.github.com/cc85b026e55265f901ef0b49cbb5c253>
- python39Packages.warrant <https://gist.github.com/bb3c818a7b638c36a4ac9dc62322eb8a>
- s3bro <https://gist.github.com/7e37998d612af333aa9d84020ebad561>
- s4cmd <https://gist.github.com/49203364e21f38fd8bab057bd130fa8c>
- sourcehut.buildsrht <https://gist.github.com/bab6002082ef992f0daf6771abd6fe98>
- sourcehut.dispatchsrht <https://gist.github.com/525285435e8f1d2b0a96a58f55561e3a>
- sourcehut.gitsrht <https://gist.github.com/aa04a4a40d52d4c4173ca65cb441d7c1>
- sourcehut.hgsrht <https://gist.github.com/5b7f07007e26cf7cc75706ddba7c38f3>
- sourcehut.hubsrht <https://gist.github.com/944d920fd619597c70fc19644432d29b>
- sourcehut.listssrht <https://gist.github.com/7ef2720a7c99fbea270abe1d4fd14cae>
- sourcehut.mansrht <https://gist.github.com/61f0562fcf9f6fed869af7a62c27b237>
- sourcehut.metasrht <https://gist.github.com/8d4bf7d9faf40cf42568ef66883995aa>
- sourcehut.pastesrht <https://gist.github.com/1234ec31d819898be583493fc7b43f06>
- sourcehut.todosrht <https://gist.github.com/e027f2eb5fc4753190ffd07322c2fa29>
- ssm-session-manager-plugin <https://gist.github.com/b7cb28fd91f2219186b618c69624f823>
- streamlit <https://gist.github.com/168f7ca49ebe2e7935c3d23e4ae8110f>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/boto3/default.nix:38:3:
```
   |
38 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/botocore/default.nix:40:3:
```
   |
40 |   meta = {
   |   ^
```
