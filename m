From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.12 -> 1.19.15
Date: Thu, 25 Feb 2021 21:23:06 +0000
Message-ID: <114398.c786232619@nixpkgs.nixlore.dev>
In-Reply-To: <114398@nixpkgs.nixlore.dev>
References: <114398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114398#issuecomment-786232619
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114398` at c2eee6cb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- mlflow-server
- python37Packages.flower
- python38Packages.flower
- python39Packages.flower
- python39Packages.tensorboardx

  7 packages failed to build:

- home-assistant <https://gist.github.com/ea8548a503435627b76de920d35c8e38>
- python37Packages.geopandas <https://gist.github.com/a00807d992045a7cc2b5a1db7a14b5ab>
- python37Packages.osmnx <https://gist.github.com/b2df3b0e09e2ecb80afcae201028b05b>
- python38Packages.geopandas <https://gist.github.com/55c7dbcfc89e5d2a92b372666e24540f>
- python38Packages.osmnx <https://gist.github.com/4ea50aee42daec644369a02c3b463edb>
- python39Packages.geopandas <https://gist.github.com/554e9d70b452443bbe9c1792e7a0e77c>
- python39Packages.osmnx <https://gist.github.com/6c28eddb4bc4a44a9f881ad18e30a8eb>

  170 packages built:

- aws-adfs <https://gist.github.com/fde80759fef3f9f16cca6d8a6d0ecc54> (python38Packages.aws-adfs)
- aws-google-auth <https://gist.github.com/35e47ac2b46757b8d2f5f4b68e5c5c86>
- aws-mfa <https://gist.github.com/a56c63ae880cf46c1c7a24c07cd13a54>
- aws-sam-cli <https://gist.github.com/275e99619da4dbef1149759fab9d8ce1>
- awscli <https://gist.github.com/a2397c1966de825619966401f587ed56>
- awsebcli <https://gist.github.com/7fb3b9a69f7ea142ae5823febbe5e675>
- awslogs <https://gist.github.com/aceb6c3a41ca1d9db84ea22f1794cb14>
- barman <https://gist.github.com/077846d367112d0e85f8cf56552b14e1>
- bash-my-aws <https://gist.github.com/abc5ede51495266268fffa8012234547>
- buildbot <https://gist.github.com/937d8cf8342d408a377169054063a2bd> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/ad621b1cf11217354cf149e202c4b81e> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/2e9c1bbedcb8ae609bca2a31cd0a034f> (python38Packages.buildbot-ui)
- certbot-full
- checkov <https://gist.github.com/c192e21b01c5995cc75356f11f815c47>
- cloud-custodian <https://gist.github.com/81667898d61356cb3a07467748bf2ac1>
- credstash <https://gist.github.com/e154eb1e6a320e8d4e3ac75a9dfa1f37> (python38Packages.credstash)
- deja-dup <https://gist.github.com/9a7e5753288c31116ccbbbefc2e92522>
- duplicity <https://gist.github.com/269e5150fa47b73bf574b8c2c00cb570>
- duply <https://gist.github.com/dc23a36c22128c62a76cd7518e21659a>
- dvc-with-remotes <https://gist.github.com/6cf6952c9c8ad51edc29bdc6f913464e>
- elasticsearch-curator <https://gist.github.com/2318e2ed409a87b6adb40699aab6ba6e>
- git-remote-codecommit <https://gist.github.com/8587347844c3ed2002138f4137452c14>
- iceshelf <https://gist.github.com/f8d60e7cac9af54f114b8def1893defb>
- lexicon <https://gist.github.com/0db83bb6f95f28f734f0e6e25dd403c1>
- luigi <https://gist.github.com/6c797aa20274aa93caaf73bf8399929a>
- mapproxy <https://gist.github.com/6781301e9d714953a45cb9f8731775de>
- nixops <https://gist.github.com/f620ab204a55cc1d252c342b5b078cbf>
- python37Packages.aiobotocore <https://gist.github.com/7815e430b0bab56fdc1ab973a9dbc0ad>
- python37Packages.aws-adfs <https://gist.github.com/0a1dfedce265cdae90c813edad6159b4>
- python37Packages.aws-sam-translator <https://gist.github.com/1d7dbf7c93341117fa10da4f27115ddc>
- python37Packages.aws-xray-sdk <https://gist.github.com/53d089de3806a8e3be58ed5553d7f739>
- python37Packages.boto3 <https://gist.github.com/7d07573a1adaa06819e224ee4f397caa>
- python37Packages.botocore <https://gist.github.com/9229fff51ef365ecdfcd8af8981769e2>
- python37Packages.buildbot <https://gist.github.com/50fd59baf1e119adec29251a592cbcdc>
- python37Packages.buildbot-full <https://gist.github.com/c689638713f10262fbc43a43c1b694c3>
- python37Packages.buildbot-ui <https://gist.github.com/82c419337b9c051230280a7a8d9e68b3>
- python37Packages.cartopy <https://gist.github.com/36dfa36a47838841b88e7427151d36f6>
- python37Packages.celery <https://gist.github.com/a5059ff0979520a2032121ed8f588a0e>
- python37Packages.certbot-dns-route53 <https://gist.github.com/6b9d28378adb78f06cb36a93106c4eca>
- python37Packages.cfn-lint <https://gist.github.com/998a7673cfd1918ba3d7073e0ef0d697>
- python37Packages.chalice <https://gist.github.com/56876cc62ef944206f4e0f8cd3f67b9e>
- python37Packages.credstash <https://gist.github.com/63e861e307d644af9e96464288404f3a>
- python37Packages.django-anymail <https://gist.github.com/98b90cb91ab6924b1db7300a350b0378>
- python37Packages.django-raster <https://gist.github.com/d0a7859832e2defc47344e074464e183>
- python37Packages.djmail <https://gist.github.com/38ed81e42a45cc068ceb96a9c8f97a90>
- python37Packages.ec2instanceconnectcli <https://gist.github.com/d8d461f3ef8ffb2fee6ac94af7b09585>
- python37Packages.fiona <https://gist.github.com/7db0730871ae93274a3f2d5b41f3d7bb>
- python37Packages.flowlogs_reader <https://gist.github.com/0935cfab0cb863bbf0f479485348a9e3>
- python37Packages.fs-s3fs <https://gist.github.com/185c77e39b8771f346314e6ead0f6717>
- python37Packages.gensim <https://gist.github.com/fc231e080d0f677f56c6cc5a42127659>
- python37Packages.gradient <https://gist.github.com/2fafb8169796c711a096b1a9327f49e6>
- python37Packages.hass-nabucasa <https://gist.github.com/22fd1ad43de0e6e3c71c22e7f73a204f>
- python37Packages.kombu <https://gist.github.com/8ae0122ec8d5ba0c99fe3b16f35c11e4>
- python37Packages.labelbox <https://gist.github.com/c52273db63df183af320f68bf62801d8>
- python37Packages.mapbox <https://gist.github.com/78d41607fa1d3577d993c9b93c5f2433>
- python37Packages.moto <https://gist.github.com/00e3716c1acf11c55c10dde734b3a2d7>
- python37Packages.pycognito <https://gist.github.com/6426a2b5085d951ab7124f918d2669d4>
- python37Packages.pynamodb <https://gist.github.com/69bba54d6a4eb00ed7c831c92e23d655>
- python37Packages.rasterio <https://gist.github.com/22e8fbba7134610d131cc3705cac7ef8>
- python37Packages.s3fs <https://gist.github.com/f2fa48168993bc3a5bc6041e6b86ee11>
- python37Packages.s3transfer <https://gist.github.com/08ee9a321ea99557573695c563cef88a>
- python37Packages.sagemaker <https://gist.github.com/41f4503ab48ce177c6f93c174166e710>
- python37Packages.sapi-python-client <https://gist.github.com/fc334a9e2465987a984c4662c7088ba7>
- python37Packages.scrapy <https://gist.github.com/5ebc7d831c50042e61c9f61b3e43f2ae>
- python37Packages.scrapy-deltafetch <https://gist.github.com/c8e78a6a0266a2a59e42911ddbadbbbe>
- python37Packages.scrapy-fake-useragent <https://gist.github.com/2a20bde03813bdadbd317d76e50eb7a3>
- python37Packages.scrapy-splash <https://gist.github.com/3f6d2f077ed53e2892732a950fb989fb>
- python37Packages.serverlessrepo <https://gist.github.com/d588d81f664334a37581322fc6f19e39>
- python37Packages.slack-sdk <https://gist.github.com/64ef99c6cbaebd6f5f91814bc9bab735>
- python37Packages.slicedimage <https://gist.github.com/bc5efce35d583d0cbed936cc0166f1de>
- python37Packages.smart_open <https://gist.github.com/c242b8868570093ff62bbbdecbfacc49>
- python37Packages.snowflake-connector-python <https://gist.github.com/ce3e8d3d73d1e842d0868f60e9940223>
- python37Packages.snowflake-sqlalchemy <https://gist.github.com/b976d01585a8434568a91f161dec6590>
- python37Packages.tensorboardx <https://gist.github.com/ecea82d8d1c97a9990ec8e10a46fbbe1>
- python37Packages.warrant <https://gist.github.com/69b289a61a2d86cdb74b4949ea093c5c>
- python38Packages.aiobotocore <https://gist.github.com/39bc5e9f2b14e4872d24ed4293ab306a>
- python38Packages.aws-sam-translator <https://gist.github.com/61866a7affd9155218ecb01dac3c2995>
- python38Packages.aws-xray-sdk <https://gist.github.com/6f100044bd9f71652a583c3ea89726db>
- python38Packages.boto3 <https://gist.github.com/12a666416d3ee568075086b9ceb532c0>
- python38Packages.botocore <https://gist.github.com/6712aa26520317043d06f1c18da0785b>
- python38Packages.cartopy <https://gist.github.com/a31a335679cd216004cd58e42adf4d4d>
- python38Packages.celery <https://gist.github.com/2878a3922830c1448ad091d405b7029d>
- python38Packages.certbot-dns-route53 <https://gist.github.com/280df1587db84e6b64100e4ffcbbc8d5>
- python38Packages.cfn-lint <https://gist.github.com/f13ae2b07380b569f1548bc6dbda2a50>
- python38Packages.chalice <https://gist.github.com/e233112b4d32e91c65647a9efdd4b08a>
- python38Packages.django-anymail <https://gist.github.com/c22547571903408f9b822ab39e985987>
- python38Packages.django-raster <https://gist.github.com/c64d690612b740d2d5b363fb92079557>
- python38Packages.djmail <https://gist.github.com/8f2cf76d686daad2538d8fa027643797>
- python38Packages.ec2instanceconnectcli <https://gist.github.com/c97212fe5b5b74b82b6882be1baa92a7>
- python38Packages.fiona <https://gist.github.com/fd17776e1e17e919c62d5139af42d9bf>
- python38Packages.flowlogs_reader <https://gist.github.com/5d099e9a158032c21e235a3b9a2bcf08>
- python38Packages.fs-s3fs <https://gist.github.com/6f3314567cadf34bb7db9857ac315a4c>
- python38Packages.gensim <https://gist.github.com/9d86b733ffcba7aa66703e89ee105d4c>
- python38Packages.gradient <https://gist.github.com/7768a59c23362337f1c4f35e16ea6c9c>
- python38Packages.hass-nabucasa <https://gist.github.com/05f97d8a4c191a1f188f84ccf7e91a05>
- python38Packages.kombu <https://gist.github.com/314a1350b75da87c60a287eec0de983c>
- python38Packages.labelbox <https://gist.github.com/e4fc9a6f26d7e2b72bc250ed2ee280cf>
- python38Packages.mapbox <https://gist.github.com/bfb3a17aa8207bdb8ccf3f7a344a90ba>
- python38Packages.moto <https://gist.github.com/4c7979633df1e6a03e8e5a82bfbe80a6>
- python38Packages.pycognito <https://gist.github.com/e7ccc0d1568b877d4df055fa416a92c2>
- python38Packages.pynamodb <https://gist.github.com/56997db2494eb2a819f6e563e77cddaa>
- python38Packages.rasterio <https://gist.github.com/6b796ff3426f659c7be51b00b4323b40>
- python38Packages.s3fs <https://gist.github.com/398309b83ea673b53e7ab0a237179b22>
- python38Packages.s3transfer <https://gist.github.com/96fef5ac0ba1448352511f6a6948dd33>
- python38Packages.sagemaker <https://gist.github.com/bfcdc01da9211e8628f980207242ee02>
- python38Packages.sapi-python-client <https://gist.github.com/53e0dd07f979750998458bd4e34e6928>
- python38Packages.scrapy <https://gist.github.com/47363941cc50ce0a0e0700acd166a967>
- python38Packages.scrapy-deltafetch <https://gist.github.com/43b074b62ef3b2711bf6969d5b713e21>
- python38Packages.scrapy-fake-useragent <https://gist.github.com/8f038f67e4b5b8f1ac74d2b9c73280cc>
- python38Packages.scrapy-splash <https://gist.github.com/ab0c34c5785b8c555a6d77373f8737b6>
- python38Packages.serverlessrepo <https://gist.github.com/edae94b7681118f93c9204170093f91f>
- python38Packages.slack-sdk <https://gist.github.com/1d097995fdcddea18f13c72cf97ecd9f>
- python38Packages.slicedimage <https://gist.github.com/f8e0e8f550af8b03fdb688bdf73fe3bf>
- python38Packages.smart_open <https://gist.github.com/2724351db1ca419399cee46234f0cb1e>
- python38Packages.snowflake-connector-python <https://gist.github.com/744076bc93c0f97ce74705fcb8c8e2cc>
- python38Packages.snowflake-sqlalchemy <https://gist.github.com/ff142791f2f2374a40a5b0394cc0d577>
- python38Packages.tensorboardx <https://gist.github.com/c4008d96d75693b9cb210e19fb1d0175>
- python38Packages.warrant <https://gist.github.com/0f27058d2b73dfd6aa7e760137de03b8>
- python39Packages.aiobotocore <https://gist.github.com/628ae6fec0d2fd21dd8262b958c99504>
- python39Packages.aws-adfs <https://gist.github.com/b4fe34d15e47f7820dfd54ba26111e36>
- python39Packages.aws-sam-translator <https://gist.github.com/2ba08b2e5a451a2c72f300f9e1c611f3>
- python39Packages.aws-xray-sdk <https://gist.github.com/cd31c5c45bfba5971730b02a5bfcac34>
- python39Packages.boto3 <https://gist.github.com/eb33519c21c157269174315e28d2ecb7>
- python39Packages.botocore <https://gist.github.com/b3e594da5b8344e23ec09b5e3b37dfa1>
- python39Packages.cartopy <https://gist.github.com/a4aee27ed5209032beeb9be20350628d>
- python39Packages.celery <https://gist.github.com/8406aaf827e0f1170a22988764bca177>
- python39Packages.certbot-dns-route53 <https://gist.github.com/d4b0f0661948f6bd4727324813562cc9>
- python39Packages.cfn-lint <https://gist.github.com/c3fac926f6e28bf1075a2dd4e32a9b40>
- python39Packages.chalice <https://gist.github.com/85e87d5fe56ca3f45c22a4b892b23e37>
- python39Packages.credstash <https://gist.github.com/66c6eba0f2b2f76729248fb3adfebb13>
- python39Packages.django-anymail <https://gist.github.com/cba640eb287355be17e8872c8a8a50fd>
- python39Packages.django-raster <https://gist.github.com/cfc5f19674e80f250aa194a73b380d3c>
- python39Packages.djmail <https://gist.github.com/aa22da0d22835de3cd348d17fe2bb8d9>
- python39Packages.ec2instanceconnectcli <https://gist.github.com/50e739796a2fc9cd8994f733065cb680>
- python39Packages.fiona <https://gist.github.com/9a4fe0f8c0a7c5efd2b242dd3df84cf5>
- python39Packages.flowlogs_reader <https://gist.github.com/db50cdd7243d203d38529edb2f8796e0>
- python39Packages.fs-s3fs <https://gist.github.com/26c4d4a17785aba3d786eb0d91d68397>
- python39Packages.hass-nabucasa <https://gist.github.com/8d4b911af312930e9ab159a35baf13ae>
- python39Packages.kombu <https://gist.github.com/5259289030ecbbcef81d14e7add93bd6>
- python39Packages.mapbox <https://gist.github.com/19ea35bccf7f0ac0a0bc7a2f71356ec6>
- python39Packages.moto <https://gist.github.com/6cd1f758a317b485faea3e8e36306b7c>
- python39Packages.pycognito <https://gist.github.com/12dd27fed94992c0d604e6bb94cf830b>
- python39Packages.pynamodb <https://gist.github.com/583c8a6bc5f1208c5ad4cbb31b2f67a7>
- python39Packages.rasterio <https://gist.github.com/142b03494a7bacdd2c7a6823cc91e553>
- python39Packages.s3fs <https://gist.github.com/805d5af743b2f0f774f83ee3b5cfaa82>
- python39Packages.s3transfer <https://gist.github.com/2411225b26241f93bf879d12d0c67e09>
- python39Packages.sagemaker <https://gist.github.com/54fb7b958f6acb3e78928c741517cd7b>
- python39Packages.sapi-python-client <https://gist.github.com/67fbf7e4f9e0bb5850fae35d17cfc2b2>
- python39Packages.scrapy <https://gist.github.com/bce570eac5194248bffc4dee2e70169e>
- python39Packages.scrapy-deltafetch <https://gist.github.com/4d1e8d769fb2a477ff925d6bc5dfdebf>
- python39Packages.scrapy-fake-useragent <https://gist.github.com/54689a88947de30744537ead6925ae72>
- python39Packages.scrapy-splash <https://gist.github.com/3d05129ef4622e96b2797f4dd9ad9ec1>
- python39Packages.serverlessrepo <https://gist.github.com/b4c80bdfe11f17c9c20b5189949a39c6>
- python39Packages.slack-sdk <https://gist.github.com/2571e9305a232eb187d2d8551222f0f4>
- python39Packages.slicedimage <https://gist.github.com/c95bb86f66edd2c25524481e8baf0a7d>
- python39Packages.warrant <https://gist.github.com/cc284e55e87797fafaa39bf756038428>
- s3bro <https://gist.github.com/a6f492aaaed1fc80dc4f3b24a705fcfb>
- s4cmd <https://gist.github.com/b65ebc57aa797857d3573f9fd6140f25>
- sourcehut.buildsrht <https://gist.github.com/4aeb669d0b11989ff3a23e9a7f4457fb>
- sourcehut.dispatchsrht <https://gist.github.com/e8c02d795b3f6b33097e54c8e0fa4136>
- sourcehut.gitsrht <https://gist.github.com/98bd36caf49b8b93bb6cd7f30432b3f2>
- sourcehut.hgsrht <https://gist.github.com/255c510bd7a4d2d7c191d57f4773d1a2>
- sourcehut.hubsrht <https://gist.github.com/4142b46e94b9e9075f9ecf95124fb4fe>
- sourcehut.listssrht <https://gist.github.com/338103ed1b13ad301dc466ff26f038a4>
- sourcehut.mansrht <https://gist.github.com/ce5b9da3dfcb464d3dd19b8e35ebc087>
- sourcehut.metasrht <https://gist.github.com/448762ad20d6526cac269ec6ac25bc57>
- sourcehut.pastesrht <https://gist.github.com/bee0ecfc30334beaace071446f9a3f37>
- sourcehut.todosrht <https://gist.github.com/6314743ec0156024f16425edd7408f43>
- ssm-session-manager-plugin <https://gist.github.com/aec686ea11037ab4270c5c34c4441329>
- streamlit <https://gist.github.com/e0311617ee88892c8f1cf5a4384b6cb5>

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
--------

Result of `nixpkgs-review pr 114398` at c2eee6cb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- mlflow-server
- python37Packages.flower
- python38Packages.flower
- python39Packages.flower
- python39Packages.tensorboardx

  16 packages failed to build:

- home-assistant <https://gist.github.com/520b821f6651d8193ef9dcf01c24a5db>
- python37Packages.cartopy <https://gist.github.com/c0d75ffd1e6838f9bdb558c968fbac14>
- python37Packages.fiona <https://gist.github.com/1cf5651d7a538da0c8661e9e4f747715>
- python37Packages.geopandas <https://gist.github.com/88f45ed8b2188ebacb130d489ad06d92>
- python37Packages.osmnx <https://gist.github.com/184ea98c6a60e1cc1f378eb6785ed9c6>
- python37Packages.tensorboardx <https://gist.github.com/e2973f559fd6ab0a2297cfbe37250d72>
- python38Packages.cartopy <https://gist.github.com/e91817280492329cd8f05dbfed247cbc>
- python38Packages.fiona <https://gist.github.com/361104f3215f1e1ee5c0a65ff08f32b9>
- python38Packages.geopandas <https://gist.github.com/59c5380cce22fc223b00a7c8f0bb53e8>
- python38Packages.osmnx <https://gist.github.com/42bfb13ac092020513b11c30c4fdc326>
- python38Packages.tensorboardx <https://gist.github.com/d345babdbead83928b953345817f0ab7>
- python39Packages.cartopy <https://gist.github.com/402d9aaff502868a886532862f9b83f9>
- python39Packages.fiona <https://gist.github.com/47c2e74fbe8b13d2e0f5628757b6848c>
- python39Packages.geopandas <https://gist.github.com/e61b3fbc790bee9157466fdf81d5c9cd>
- python39Packages.osmnx <https://gist.github.com/459c17bf6f6ac4c5fe5d24c628bb3978>
- python39Packages.slicedimage <https://gist.github.com/50188bed59792f68dcd07fb35b734b8b>

  152 packages built:

- aws-adfs <https://gist.github.com/61df93c5910d8425222787873f892541> (python38Packages.aws-adfs)
- aws-google-auth <https://gist.github.com/aeeb1662cc43aa7e42501b1bb4a1aac2>
- aws-mfa <https://gist.github.com/9345f5d7c55d9c103e82972ec89a5a7e>
- aws-sam-cli <https://gist.github.com/d27f6b7e72c7b1785150f374d14fdea0>
- awscli <https://gist.github.com/9d9ac3c2bcfc5df0d8a544cebeadf50f>
- awsebcli <https://gist.github.com/95f780d43d97f209fc5a38d70c3dd0db>
- awslogs <https://gist.github.com/cd81818c946a422256f9b66cf8d84a51>
- barman <https://gist.github.com/24abe3d05bae2776c50ebfd7912409d0>
- checkov <https://gist.github.com/ee5222e43ce4c37048e2bebd6136b9b4>
- cloud-custodian <https://gist.github.com/7cb28d0ecd4669b8ff4048b3091feee0>
- credstash <https://gist.github.com/bda90d341d17d9f80427ce554ac3d123> (python38Packages.credstash)
- deja-dup <https://gist.github.com/ce1dee6b136614e1b831d1314a528247>
- duplicity <https://gist.github.com/1c0a912c1564a55cb67fdcaf55d498ba>
- duply <https://gist.github.com/af9962cde839e9add35e2ef16c6f651b>
- dvc-with-remotes <https://gist.github.com/fc0e811b6559179ffac396ac301ec9d3>
- elasticsearch-curator <https://gist.github.com/5a13a0fca9fc1c6ac3a3c1ce997dc813>
- git-remote-codecommit <https://gist.github.com/ef1629a5cfcd43954c17795be775475e>
- iceshelf <https://gist.github.com/c90508b2a2a64ea9f0d416bd3b0378d4>
- lexicon <https://gist.github.com/836aad832b7fe8549f826547d03d0b96>
- luigi <https://gist.github.com/08eec394a597eb4ee4c7ba83f7705f08>
- mapproxy <https://gist.github.com/fff4fe24922a6158a6ac51b84232a04f>
- nixops <https://gist.github.com/5f04cb7e15c9d67651f932badeb6e64b>
- python37Packages.aiobotocore <https://gist.github.com/e035fba5de75afda61164a1b2bc666fb>
- python37Packages.aws-adfs <https://gist.github.com/575a93f6cc14f3d7d3eab4f4befe9c41>
- python37Packages.aws-sam-translator <https://gist.github.com/937194b6440b7eb9ce6fe3f029ab44a8>
- python37Packages.aws-xray-sdk <https://gist.github.com/6d074e8216033542d8f82cc2badd32c1>
- python37Packages.boto3 <https://gist.github.com/6c967460bd97eb0f110c320c40f12c61>
- python37Packages.botocore <https://gist.github.com/1788352816e5c94a7abc5e2c5502b7ed>
- python37Packages.celery <https://gist.github.com/f6a68c41c66980075fe288d9c4f75512>
- python37Packages.certbot-dns-route53 <https://gist.github.com/ebee24c0f4a6fac7d2e65a95a7011412>
- python37Packages.cfn-lint <https://gist.github.com/348fb0c9c0fa9d54af5ba875c6c0fabc>
- python37Packages.chalice <https://gist.github.com/d511a9ef55938889a2dd690d57bf3688>
- python37Packages.credstash <https://gist.github.com/884eadb97366bba755dd2c90c0a32d3e>
- python37Packages.django-anymail <https://gist.github.com/e6dbef4cd6cc36e554c228184785be6d>
- python37Packages.django-raster <https://gist.github.com/098e6bdee28058b25a3900627c3d77e1>
- python37Packages.djmail <https://gist.github.com/bda718aac7720fcf9da0fa78097ff966>
- python37Packages.ec2instanceconnectcli <https://gist.github.com/0fdc5571c49f59cca075fd70196f9ed4>
- python37Packages.flowlogs_reader <https://gist.github.com/08a57643d65ec987ce0cd490844cf6c5>
- python37Packages.fs-s3fs <https://gist.github.com/66029318936272fc6d8dc9e6e3c8f5d1>
- python37Packages.gensim <https://gist.github.com/6dc4ae7daa61275834ecdd1ac1cbe763>
- python37Packages.gradient <https://gist.github.com/e5ed94dd50d0ece1584113d497b8ea5c>
- python37Packages.hass-nabucasa <https://gist.github.com/978f3d90391ddf6a03d452a3a9fa9fdf>
- python37Packages.kombu <https://gist.github.com/dbacd31f7de8e24a92ddbfdbab326816>
- python37Packages.labelbox <https://gist.github.com/8d8380323a22a76f54a3dabdc2e84559>
- python37Packages.mapbox <https://gist.github.com/f8fea942a00a4b85db4004c739194ae4>
- python37Packages.moto <https://gist.github.com/ce9e08e712e86bc36c7de54f24fc63dc>
- python37Packages.pycognito <https://gist.github.com/7e37ec074c16b3d0ef052ad285e52ecb>
- python37Packages.pynamodb <https://gist.github.com/a023000fc500a5329a662b57cd2b348c>
- python37Packages.rasterio <https://gist.github.com/f421b50cda84e8ea6823cc083085362b>
- python37Packages.s3fs <https://gist.github.com/3fab82bcacabf5021148adeb70e44a78>
- python37Packages.s3transfer <https://gist.github.com/a4e939f8f85a3e865a2ecc1ac75efd55>
- python37Packages.sagemaker <https://gist.github.com/0ba1897a5d13c02764cad3094bd7a6a4>
- python37Packages.sapi-python-client <https://gist.github.com/9a914f18bf8dc5694b8cde503258aae8>
- python37Packages.scrapy <https://gist.github.com/73e09294ec2f3f39bfa62fbb4d522b91>
- python37Packages.scrapy-deltafetch <https://gist.github.com/c1ea39594d71d3800c05ba120aed2911>
- python37Packages.scrapy-fake-useragent <https://gist.github.com/1415cc165cf1a4a0c45282e897c718d3>
- python37Packages.scrapy-splash <https://gist.github.com/338e0cfc0491a72e396904506b744d4e>
- python37Packages.serverlessrepo <https://gist.github.com/a7fdd38ce11ca479a719054ed7eb1679>
- python37Packages.slack-sdk <https://gist.github.com/a40ef2594dc870bf11971823b8b3c44b>
- python37Packages.slicedimage <https://gist.github.com/994e1a17862fa5313027d2b9cb65a489>
- python37Packages.smart_open <https://gist.github.com/25e13940614bb1fe4fa84ea8cc541b19>
- python37Packages.snowflake-connector-python <https://gist.github.com/9f5d4f3f3b0cbfe92c7f95f3395770e7>
- python37Packages.snowflake-sqlalchemy <https://gist.github.com/809f64ace9ed8b78d04540ff1990605d>
- python37Packages.warrant <https://gist.github.com/e4479aa84233ed3eee01cdf03d931e04>
- python38Packages.aiobotocore <https://gist.github.com/ccd0ec5d951808892bc6048eed21f8f2>
- python38Packages.aws-sam-translator <https://gist.github.com/648f821bd25f0c76a533a8a0b724f4a5>
- python38Packages.aws-xray-sdk <https://gist.github.com/e31e739e3a3250d9cb09db8ddf7ec128>
- python38Packages.boto3 <https://gist.github.com/20b97c6b6900c79ccf31a9f96870644c>
- python38Packages.botocore <https://gist.github.com/18520d1cd18be4b094226b36597eaa10>
- python38Packages.celery <https://gist.github.com/66a978e4167b67bfc1212b097f691d8d>
- python38Packages.certbot-dns-route53 <https://gist.github.com/4040466b11fe6cf13ada2286bb11633e>
- python38Packages.cfn-lint <https://gist.github.com/4eff18c70db7aa4f5daea0893961c0b0>
- python38Packages.chalice <https://gist.github.com/d2da66c8b8bc629b542a40d507fca258>
- python38Packages.django-anymail <https://gist.github.com/f5e4ec4c078e736edc139024ab7727d3>
- python38Packages.django-raster <https://gist.github.com/be6df076907d6a5f2a8ff637f36218c8>
- python38Packages.djmail <https://gist.github.com/77cfaae4b2a96c354b6fe902a880d178>
- python38Packages.ec2instanceconnectcli <https://gist.github.com/202eea6579edf328745f8e3dfcecd926>
- python38Packages.flowlogs_reader <https://gist.github.com/09037244b99f63c1e21971b67a3a0652>
- python38Packages.fs-s3fs <https://gist.github.com/58f4f7544c8d5a117ededdd4e2703fb9>
- python38Packages.gensim <https://gist.github.com/6f8255f8e091604fc649df2b93a47b22>
- python38Packages.gradient <https://gist.github.com/bd9c4ca715d527e123529f94ed2038fb>
- python38Packages.hass-nabucasa <https://gist.github.com/a5a78d24307225b34a0b5e38026124d8>
- python38Packages.kombu <https://gist.github.com/52a007117b3fd9a9dba6a605c3e4cb28>
- python38Packages.labelbox <https://gist.github.com/df8bdc40a65391e36c93a80e4475a045>
- python38Packages.mapbox <https://gist.github.com/25da53f46adddc91fb40a317c87d563d>
- python38Packages.moto <https://gist.github.com/6919b36badb78039de0e09418c3f7844>
- python38Packages.pycognito <https://gist.github.com/17f8e2265ecbee10e68f3c93501d97be>
- python38Packages.pynamodb <https://gist.github.com/21c01ba90bc5ba39a4889027c50f80f5>
- python38Packages.rasterio <https://gist.github.com/7d60caae4ac217ca4b5d04501496f7e7>
- python38Packages.s3fs <https://gist.github.com/77c00fa707676293f7f81736cf22b48d>
- python38Packages.s3transfer <https://gist.github.com/e8c34bee44b15a47cb8fe68faf856455>
- python38Packages.sagemaker <https://gist.github.com/06c3fccac9c4bedf291ec2cb36e892d3>
- python38Packages.sapi-python-client <https://gist.github.com/fef941cc1f5d50cf0522755ee3512fc1>
- python38Packages.scrapy <https://gist.github.com/73789fdf5788bff6f6d505a6f089adec>
- python38Packages.scrapy-deltafetch <https://gist.github.com/a3f1db27f5783f11cb87b5966744b22a>
- python38Packages.scrapy-fake-useragent <https://gist.github.com/4f2988f88e3d0eaf881b83867529bb0c>
- python38Packages.scrapy-splash <https://gist.github.com/64e76e88625209ddab966924053a4e4e>
- python38Packages.serverlessrepo <https://gist.github.com/0df593cab0431c3d14adcee7b04e39e0>
- python38Packages.slack-sdk <https://gist.github.com/9a6eb516a8448048f0d2c1e9f069bf03>
- python38Packages.slicedimage <https://gist.github.com/8274a2e613829b1f4b6ede2f97d4913a>
- python38Packages.smart_open <https://gist.github.com/b7dbc7c6a3c3900fd852766171295602>
- python38Packages.snowflake-connector-python <https://gist.github.com/5af355396bd9ebc9613e8d0548925d58>
- python38Packages.snowflake-sqlalchemy <https://gist.github.com/3fadcc39afb43579648f8e2aaa0dccfe>
- python38Packages.warrant <https://gist.github.com/39100325bc9c161e6718eda0b2fe1e07>
- python39Packages.aiobotocore <https://gist.github.com/ffdf2926ed2876df56794857b171ccc2>
- python39Packages.aws-adfs <https://gist.github.com/8a80dfcf4d8feb5cf26b77c25c85d4bc>
- python39Packages.aws-sam-translator <https://gist.github.com/1a88c49ba82f8007fccd20c83d5164bb>
- python39Packages.aws-xray-sdk <https://gist.github.com/8087f87d866aa8dc60d6daca5c730842>
- python39Packages.boto3 <https://gist.github.com/a0fd42912225c6f1d8c0d59c83ad545a>
- python39Packages.botocore <https://gist.github.com/8a8ad32a5ed4f4f060baad1546f7e6d9>
- python39Packages.celery <https://gist.github.com/0e0c498aebc53c2b92e5cb62b9f54e53>
- python39Packages.certbot-dns-route53 <https://gist.github.com/3be28ef06a08ef870bc5145c65161406>
- python39Packages.cfn-lint <https://gist.github.com/7d82e1cf4d587eb07f27dd7e46b72a5e>
- python39Packages.chalice <https://gist.github.com/bea280cad1c6f67885c30352865302a5>
- python39Packages.credstash <https://gist.github.com/999685d1157f647a5213259b210ccd72>
- python39Packages.django-anymail <https://gist.github.com/2356ea28afaf894aa6afad31b13d8297>
- python39Packages.django-raster <https://gist.github.com/a44d870d0503d7375b8cd90bae1815e9>
- python39Packages.djmail <https://gist.github.com/a07d3d483697b8961651ddc4bccce94d>
- python39Packages.ec2instanceconnectcli <https://gist.github.com/44863348ec1c10eb43b58f62ff91e1b7>
- python39Packages.flowlogs_reader <https://gist.github.com/e0c6ef35623d821298aeccc23b4bac05>
- python39Packages.fs-s3fs <https://gist.github.com/6a00b102eab7e4eca93c5e7ee2d98cc6>
- python39Packages.hass-nabucasa <https://gist.github.com/314fef800ffdc65f472513fdbe010f6b>
- python39Packages.kombu <https://gist.github.com/9622e30e8859ae8c6771a7796b561ac9>
- python39Packages.mapbox <https://gist.github.com/318d6b75486afb67f7eb197911ee61ff>
- python39Packages.moto <https://gist.github.com/8a91d3fa027b1425fb10c0d4754529db>
- python39Packages.pycognito <https://gist.github.com/056a2806f70a4f79001b970f3ea90c3f>
- python39Packages.pynamodb <https://gist.github.com/8ac14552cbed8190484cb3b2bdebc6c1>
- python39Packages.rasterio <https://gist.github.com/51a7623592aeb695ea583be9e3672055>
- python39Packages.s3fs <https://gist.github.com/308787728e8dd9fb3598d233f5e283b1>
- python39Packages.s3transfer <https://gist.github.com/af13604fac13d429cf2f1817e1f9852a>
- python39Packages.sagemaker <https://gist.github.com/e3bff9aa296c6108ce389fc8ff1e5e48>
- python39Packages.sapi-python-client <https://gist.github.com/5f7c7a870f2ec29bc6d8bf08138b8a2d>
- python39Packages.scrapy <https://gist.github.com/93e8966a6f0d9fb1cc0b947dec0bc78f>
- python39Packages.scrapy-deltafetch <https://gist.github.com/e2392b93084aa7d80c6e62d2029a10c8>
- python39Packages.scrapy-fake-useragent <https://gist.github.com/442f2a44c0bfc8d3d7338c4398bd4dbc>
- python39Packages.scrapy-splash <https://gist.github.com/66b039ed8c1558f35cbdb62ef2903976>
- python39Packages.serverlessrepo <https://gist.github.com/19fb20f3da31675f6ebbb5569e9a182e>
- python39Packages.slack-sdk <https://gist.github.com/7c54baf16d1498bba0b91892c57df50b>
- python39Packages.warrant <https://gist.github.com/ee4739204acbdb46a530518833e4ec55>
- s3bro <https://gist.github.com/a2abc8d8046da3ecd9243a04d9bad2a4>
- s4cmd <https://gist.github.com/c696b049b8a4bc835ffa2f68511e2da3>
- sourcehut.buildsrht <https://gist.github.com/7f38d8b57bb1a18dd5056070a193cca4>
- sourcehut.dispatchsrht <https://gist.github.com/2afd6526663fee613dc4a98376f2e584>
- sourcehut.gitsrht <https://gist.github.com/ef34d97700dbd1db0b6d77ebf65dc657>
- sourcehut.hgsrht <https://gist.github.com/31fab49c60e3a10da00d28e6037e7d70>
- sourcehut.hubsrht <https://gist.github.com/b2783fe842795038d51db0c90ef3cd13>
- sourcehut.listssrht <https://gist.github.com/a91e06bddbcbcbc6954617edb30854f1>
- sourcehut.mansrht <https://gist.github.com/4f1a2dd947b0fcdfdabdd5aec2a95b37>
- sourcehut.metasrht <https://gist.github.com/971080f7a555d8231fbcd046815bb904>
- sourcehut.pastesrht <https://gist.github.com/2932eb4065297a2ed0a52bffb8a5f8b5>
- sourcehut.todosrht <https://gist.github.com/98cb06311d2817aa51603940f67a1910>
- streamlit <https://gist.github.com/6c556486fac097ad7903ac3901f7def4>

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
