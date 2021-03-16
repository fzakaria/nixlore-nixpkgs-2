From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.27 -> 1.19.28
Date: Tue, 16 Mar 2021 15:31:21 +0000
Message-ID: <116525.c800365724@nixpkgs.nixlore.dev>
In-Reply-To: <116525@nixpkgs.nixlore.dev>
References: <116525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116525#issuecomment-800365724
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116525` at 5c9be8e4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- awsebcli
- mlflow-server
- python38Packages.cartopy
- python38Packages.flower
- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.cartopy
- python39Packages.flower
- python39Packages.geopandas
- python39Packages.osmnx

  1 package failed to build (new failures):

- python38Packages.gradient <https://gist.github.com/65c704fa268114e5e37698dc528f0343>

  9 packages skipped due to time constraints:

- mapproxy
- python38Packages.fiona
- python38Packages.labelbox
- python38Packages.rasterio
- python38Packages.tensorboardx
- python39Packages.fiona
- python39Packages.rasterio
- python39Packages.tensorboardx
- tts

  106 packages built successfully:

- aws-adfs <https://gist.github.com/87516ee6118f72ed353d8748c40ee99b> (python38Packages.aws-adfs)
- aws-google-auth <https://gist.github.com/754ab9f943e6d2d0e736807357f7b56d>
- aws-mfa <https://gist.github.com/9fe4cc6ff6d8066a5b22d240923d54ae>
- aws-sam-cli <https://gist.github.com/e5d39c0bd0b23d75b778adf8868bd436>
- awscli <https://gist.github.com/b53e13a9d722b8eea5253f3db087222d>
- awslogs <https://gist.github.com/88675fefbca24220c3104794ccb7791d>
- barman <https://gist.github.com/63c0e455a1dc896ad8a823bf93ca4917>
- checkov <https://gist.github.com/a375e6f0d54f1531f6459e23ef9f1e24>
- cloud-custodian <https://gist.github.com/891a170b159ea9406c906e399a68bccf>
- credstash <https://gist.github.com/3c6e80a579e743fe4f371efbbf3c0815> (python38Packages.credstash)
- deja-dup <https://gist.github.com/11fe6d1c03f23f6e8eac6f211cd6c021>
- duplicity <https://gist.github.com/7d4ae087acfc1b6e928e6acca260e8af>
- duply <https://gist.github.com/a9bfc9bcc22025aea05b8f8f27c62a84>
- dvc-with-remotes <https://gist.github.com/2b5c5a0ffed247919d57d699be75e1c9>
- elasticsearch-curator <https://gist.github.com/dd08f202c1ea368bed156860ce7ae5e2>
- git-remote-codecommit <https://gist.github.com/079cbf9dfeaaa7caf26fc206422feedc>
- home-assistant
- iceshelf <https://gist.github.com/f2e6d5ed0c715809874c35893847711b>
- lexicon <https://gist.github.com/047b4459f7de1c5ab7827b2cb611ba99>
- luigi <https://gist.github.com/27cd0b0c9953902201d03e68dd18d279>
- nixops <https://gist.github.com/a09488bc07ea714a655d09e6181ac9c1>
- python38Packages.aiobotocore <https://gist.github.com/6982ce435e6706972c0bef0c8465efd2>
- python38Packages.aws-sam-translator <https://gist.github.com/4491ffab62d46fc17b3498c9278995c4>
- python38Packages.aws-xray-sdk <https://gist.github.com/547e2ce4b6fbfb497b12e4f86f1e7a37>
- python38Packages.boto3 <https://gist.github.com/46384f82b33436d77d67afdef650bb54>
- python38Packages.botocore <https://gist.github.com/842d0f6a2ad6633c3d6a25c4c80b4287>
- python38Packages.celery <https://gist.github.com/ee0c723585970ec6760133630aee1c80>
- python38Packages.certbot-dns-route53 <https://gist.github.com/ddf8ad8a1c42833b32d8cb8227a71a41>
- python38Packages.cfn-lint <https://gist.github.com/4e8c3c158941882d860e7a8e0bbf9315>
- python38Packages.chalice <https://gist.github.com/8c95c5ac252028f65591f32e6a33f5c5>
- python38Packages.django-anymail <https://gist.github.com/180c9781f58d269692e39d13e147fdcd>
- python38Packages.django-raster <https://gist.github.com/67acb38ec89fa98189b812f65db7c128>
- python38Packages.djmail <https://gist.github.com/7ff43914b0cd7e63c3a92d20588a35de>
- python38Packages.ec2instanceconnectcli <https://gist.github.com/07f53645d2a448a531ee31e7816d0585>
- python38Packages.flowlogs_reader <https://gist.github.com/365e9082e9dfe56999216f49dc094986>
- python38Packages.fs-s3fs <https://gist.github.com/a7edc975b4edeb8f777889875d8a9459>
- python38Packages.gensim <https://gist.github.com/18fc24e06dfe4ac74b91f8b98d9750d1>
- python38Packages.hass-nabucasa <https://gist.github.com/320e7a2aa38f1afe7da1f10e61b1620d>
- python38Packages.kombu <https://gist.github.com/08af5c547d194d8659adc4ad75010bb6>
- python38Packages.mapbox <https://gist.github.com/c26f99788ce3f89a41df0972bdfae1ed>
- python38Packages.moto <https://gist.github.com/db69a30619cb54d0419e93d2760ccef5>
- python38Packages.pycognito <https://gist.github.com/76ca7fcb95a8212c518385559edaa31b>
- python38Packages.pynamodb <https://gist.github.com/718a56b61bdf1361d6d5aea98c94903a>
- python38Packages.s3fs <https://gist.github.com/f5d6ce867a79220023154bbd6c176061>
- python38Packages.s3transfer <https://gist.github.com/8e76e44c8150c537365856d8182893ff>
- python38Packages.sagemaker <https://gist.github.com/31f6a3ec2ea9a5c8c496fafeb5cf7343>
- python38Packages.sapi-python-client <https://gist.github.com/655115ca55ff59c802c59f512a182408>
- python38Packages.scrapy <https://gist.github.com/c3e219bea31b72fd19f7fc5d2788b2e2>
- python38Packages.scrapy-deltafetch <https://gist.github.com/d4c940e9d7f493d1f16d54381fd718f9>
- python38Packages.scrapy-fake-useragent <https://gist.github.com/606fc4cd0905df55945293d212be1c92>
- python38Packages.scrapy-splash <https://gist.github.com/df84b99bbe0bde64ebe010d71342e399>
- python38Packages.serverlessrepo <https://gist.github.com/ec8c0f7ef8386ccb3983b9af03a98140>
- python38Packages.slack-sdk <https://gist.github.com/21ef259059e5825cbe038a52d4ec74a5>
- python38Packages.slicedimage <https://gist.github.com/a113837ae87cb5949c340b58d69e9681>
- python38Packages.smart_open <https://gist.github.com/3d70b1b1ddf0487ef3957322515c3a23>
- python38Packages.snowflake-connector-python <https://gist.github.com/6a1d3637d0331a0f0fef5cdc7a8d418a>
- python38Packages.snowflake-sqlalchemy <https://gist.github.com/2ef2f61ddd255fa755e059ed8a11374d>
- python38Packages.warrant <https://gist.github.com/bc4a56f476e4672942617e6dadff555b>
- python39Packages.aiobotocore <https://gist.github.com/642ff478b542dd256762975e9df53568>
- python39Packages.aws-adfs <https://gist.github.com/b16392c9088e4d252665b3905d5ef550>
- python39Packages.aws-sam-translator <https://gist.github.com/3f6c754b1f5279a9d03874acdd0527d7>
- python39Packages.aws-xray-sdk <https://gist.github.com/14efae857f91bfcd62eabaa3d4ee789b>
- python39Packages.boto3 <https://gist.github.com/375b88d695b3cb7e1943196710c4d050>
- python39Packages.botocore <https://gist.github.com/3ce6e7364147823710a8ca75e8b74da8>
- python39Packages.celery <https://gist.github.com/615e1f079ab7676b09fb704477f10afd>
- python39Packages.certbot-dns-route53 <https://gist.github.com/9fa6312b379c583a6f8857760381a39c>
- python39Packages.cfn-lint <https://gist.github.com/3497f989b874d403bf5b0a25da1bd540>
- python39Packages.chalice <https://gist.github.com/06aebb2d446e89d4e7cb6287f0b53b7c>
- python39Packages.credstash <https://gist.github.com/732d52d9817c10bcd93a6ea9550f723a>
- python39Packages.django-anymail <https://gist.github.com/350f8e31a154b60e5ca662239dc97f62>
- python39Packages.django-raster <https://gist.github.com/6576a779c77a6afc62dba96a8c44605d>
- python39Packages.djmail <https://gist.github.com/78fb04ded81bda2b92e13fe4695136ad>
- python39Packages.ec2instanceconnectcli <https://gist.github.com/5b953d5b46629e4f9e29101f8e14f3fb>
- python39Packages.flowlogs_reader <https://gist.github.com/105e88cbd9c8c1eb4dcda9008f6638b4>
- python39Packages.fs-s3fs <https://gist.github.com/afbf74cbe9aac88a6250ff57bfebabd9>
- python39Packages.hass-nabucasa <https://gist.github.com/6150d317ce5fe85d0aff9dc0a1533c30>
- python39Packages.kombu <https://gist.github.com/1b84bf40673febc081c9a00493de3989>
- python39Packages.mapbox <https://gist.github.com/406de56c9b86acabb967e186724f6e50>
- python39Packages.moto <https://gist.github.com/dca6d983c48a33bd5cba539e04210ec5>
- python39Packages.pycognito <https://gist.github.com/32db7c6ac33664d115190244fd37739e>
- python39Packages.pynamodb <https://gist.github.com/d41ed2dc4457cda376b0e102683a9635>
- python39Packages.s3fs <https://gist.github.com/be85cd488d8888fc4d01d0cdd05c647e>
- python39Packages.s3transfer <https://gist.github.com/7c4c1c33820496e3032edc1177f07158>
- python39Packages.sagemaker <https://gist.github.com/4fa142a12deab0b52f71715dd54bc534>
- python39Packages.sapi-python-client <https://gist.github.com/bd27594c3c23a89dc306b0fa40f5438b>
- python39Packages.scrapy <https://gist.github.com/0581b04596e11f0709ec95153b3a5ab3>
- python39Packages.scrapy-deltafetch <https://gist.github.com/b0d8c12da7d6999211c80936b2ff5c53>
- python39Packages.scrapy-fake-useragent <https://gist.github.com/b9c75785cddf156cf5031e00bb92829f>
- python39Packages.scrapy-splash <https://gist.github.com/9170d72eea8fb54e9df48eb760766721>
- python39Packages.serverlessrepo <https://gist.github.com/eb4fb034e4efce48ff1d2d666add6ca7>
- python39Packages.slack-sdk <https://gist.github.com/7062d881ab2071c148032ebe1f4bd85c>
- python39Packages.slicedimage <https://gist.github.com/ae8238a405ac60815fe977e374341345>
- python39Packages.warrant <https://gist.github.com/c7bd4b7e5244326620cc3130e3cbdc61>
- s3bro <https://gist.github.com/a22e70ddd180fe1b0281f2bbd6734e92>
- s4cmd <https://gist.github.com/51a53ef991b4ae714351aeb725193ef5>
- sourcehut.buildsrht <https://gist.github.com/a02b1c82dc99e346da9e108fa34f0cb2>
- sourcehut.dispatchsrht <https://gist.github.com/9565c6bb15ab57df6e8bcfdcd765ba33>
- sourcehut.gitsrht <https://gist.github.com/4845280ca5e29b49fc0b732ee9211a2a>
- sourcehut.hgsrht <https://gist.github.com/13641e176e397f8e2373335ad11472c8>
- sourcehut.hubsrht <https://gist.github.com/192cf6b7872730e2c119dfd1e5a74dc5>
- sourcehut.listssrht <https://gist.github.com/8913797a452a60cc8d9ab42418429d67>
- sourcehut.mansrht <https://gist.github.com/771f45b30a88c4dd6ef3d444ebbd8f8f>
- sourcehut.metasrht <https://gist.github.com/b85e89193fd05619a36ca062dcadcab2>
- sourcehut.pastesrht <https://gist.github.com/79512962935a3a2ac6c130d8f99e34bb>
- sourcehut.todosrht <https://gist.github.com/ac53024ee42cf7ba6caaee7b69c56791>
- streamlit <https://gist.github.com/0e56d871faa6d18d1bea5e6c96361200>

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

Result of `nixpkgs-review pr 116525` at 5c9be8e4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- awsebcli
- mlflow-server
- python38Packages.cartopy
- python38Packages.flower
- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.cartopy
- python39Packages.flower
- python39Packages.geopandas
- python39Packages.osmnx

  1 package failed to build (new failures):

- python38Packages.gradient <https://gist.github.com/2e34b85c527d7b67ccfbec30f860668a>

  3 packages skipped due to time constraints:

- python38Packages.tensorboardx
- python39Packages.tensorboardx
- tts

  118 packages built successfully:

- aws-adfs <https://gist.github.com/5596b2529843ffa397b698ca1ae1adad> (python38Packages.aws-adfs)
- aws-google-auth <https://gist.github.com/7385f4de234494c8ad9d00de162ea689>
- aws-mfa <https://gist.github.com/dca7bd530a13f6ae2690d0ff60b63686>
- aws-sam-cli <https://gist.github.com/51476bfc2dbde39dbba436495fcdd304>
- awscli <https://gist.github.com/a5f91901aab5d2d21b5a592fd76741ae>
- awslogs <https://gist.github.com/f11514db3cb6d15683221800a37340fe>
- barman <https://gist.github.com/885a5b1cf6e13be3e85bc660328a00e5>
- bash-my-aws <https://gist.github.com/3bb9e410570a2f0b980995b62a23edef>
- buildbot <https://gist.github.com/7734e6b71785449962f2e329692b756c> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/190596229f39f2c7d2b54dd283e30da9> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/9cea4f4f03e5611fcf51d21386b1c6b2> (python38Packages.buildbot-ui)
- certbot-full
- checkov <https://gist.github.com/cca4915778763bab68527c1fbc009d3a>
- cloud-custodian <https://gist.github.com/9d4de323f68601ded957a99ed515f072>
- credstash <https://gist.github.com/54363c6fe6d1c43cd0387895f620af65> (python38Packages.credstash)
- deja-dup <https://gist.github.com/179b7dc810d09fc2b9059513f5b327a9>
- duplicity <https://gist.github.com/8c2dc55209b0f2ae19db6914173d92e8>
- duply <https://gist.github.com/051fc1c909c474a06c8705049c81af62>
- dvc-with-remotes <https://gist.github.com/6d6861fb5527943297746ee1c1291172>
- elasticsearch-curator <https://gist.github.com/3dc6711597ec7f510aa030215d5521a8>
- git-remote-codecommit <https://gist.github.com/1fc42162ea79148a06068eff075b64fb>
- home-assistant
- iceshelf <https://gist.github.com/c68d13f4e61f193b7d4ecd9abe90b5c8>
- lexicon <https://gist.github.com/4f575ebdd249f2f422ebc17d27b5e05d>
- luigi <https://gist.github.com/fcae871df65f746217e92578c8b18ee8>
- mapproxy <https://gist.github.com/eb73cde80c173954617f1da2ccc92968>
- nixops <https://gist.github.com/5b607246efa7f34a7824144b38fac588>
- python38Packages.aiobotocore <https://gist.github.com/9dd938280f45692e7ee1049e0a64bdf9>
- python38Packages.aws-sam-translator <https://gist.github.com/bd6532053114f1ea707963157e1dabf1>
- python38Packages.aws-xray-sdk <https://gist.github.com/f777e6c70512c5ec23ce2b0678c9a366>
- python38Packages.boto3 <https://gist.github.com/b50afe2f7ceba1bfb7cb3a6d3866462b>
- python38Packages.botocore <https://gist.github.com/0e055ae0e125d7de56323710086fdb53>
- python38Packages.celery <https://gist.github.com/f23539914137addf1d7518457e7d7131>
- python38Packages.certbot-dns-route53 <https://gist.github.com/d209150a6f0d4fba14d9438378159e21>
- python38Packages.cfn-lint <https://gist.github.com/bdd1b23aa3660dac6a518c13ce69b222>
- python38Packages.chalice <https://gist.github.com/1d4534159660352392c540a47832b577>
- python38Packages.django-anymail <https://gist.github.com/b414adc6c41cb0945fad6b0bfc5fd99b>
- python38Packages.django-raster <https://gist.github.com/badbfad6a73d0bbb828129424454bb37>
- python38Packages.djmail <https://gist.github.com/9d9a3c44ecc35354b152842da56badb0>
- python38Packages.ec2instanceconnectcli <https://gist.github.com/b9726afb06fefb62e6a4ce671ddc6c3f>
- python38Packages.fiona <https://gist.github.com/5a0bb09467201d207e5a0d0eadd74df7>
- python38Packages.flowlogs_reader <https://gist.github.com/114bc3a445e532b0725908510e8d09fe>
- python38Packages.fs-s3fs <https://gist.github.com/77f09abb6537aff8777cfeabd72f56ff>
- python38Packages.gensim <https://gist.github.com/6869ca9987ab5d84860bc98246ab4b86>
- python38Packages.hass-nabucasa <https://gist.github.com/fca3203719ed418e3422f74877a1ca7f>
- python38Packages.kombu <https://gist.github.com/4f757167a3de66113df3f31f97401935>
- python38Packages.labelbox <https://gist.github.com/1e2bd533666efeab07b8e0867d864321>
- python38Packages.mapbox <https://gist.github.com/5dc9626c920548ef7fcf44a220f6a7a4>
- python38Packages.moto <https://gist.github.com/bd67f292614ed876d7f7758487cf275c>
- python38Packages.pycognito <https://gist.github.com/64b3bdbe4e0667b6db8e3d42e1bdb46f>
- python38Packages.pynamodb <https://gist.github.com/2c6f5e455fc7ef4106fb452e51fdabdb>
- python38Packages.rasterio <https://gist.github.com/433ba25f215e2927a870f5b474d54e28>
- python38Packages.s3fs <https://gist.github.com/722dc0af5f370aaee7bbab02f56ca81a>
- python38Packages.s3transfer <https://gist.github.com/b166a494589ca79117712a987b7b1c32>
- python38Packages.sagemaker <https://gist.github.com/3cdf3437e99811430926f4d57c953c69>
- python38Packages.sapi-python-client <https://gist.github.com/0fde98e0d4c675635b0c0b8662d38ee4>
- python38Packages.scrapy <https://gist.github.com/9b47833595014e8dc563f7f580aff92b>
- python38Packages.scrapy-deltafetch <https://gist.github.com/1de5510667b3c5f05790bee86d26e48f>
- python38Packages.scrapy-fake-useragent <https://gist.github.com/defa65520c9eb3f2f48aaa1e8ac4c3b5>
- python38Packages.scrapy-splash <https://gist.github.com/f3fa58a92201c3bb847dddf48925241c>
- python38Packages.serverlessrepo <https://gist.github.com/de81811d67ef0e6e96054724b0b2f432>
- python38Packages.slack-sdk <https://gist.github.com/b88888e7dfb44e9b81223123298b3103>
- python38Packages.slicedimage <https://gist.github.com/1c4a7abe341c3b9c5c6fff780336f0fe>
- python38Packages.smart_open <https://gist.github.com/af21e5ac9c3bd448686164ac85b94dcf>
- python38Packages.snowflake-connector-python <https://gist.github.com/f2bd6110da731f8b4042661c19199e7a>
- python38Packages.snowflake-sqlalchemy <https://gist.github.com/645053b284be5a29317d98e17c0b31ec>
- python38Packages.warrant <https://gist.github.com/f18ef363b533c8a382837fad167c5350>
- python39Packages.aiobotocore <https://gist.github.com/b39d801c9ffcae1f24345a2a31eb28b3>
- python39Packages.aws-adfs <https://gist.github.com/2cde4249d8c4fb32a2fa0cccaa4f712f>
- python39Packages.aws-sam-translator <https://gist.github.com/2dd66881ee5f0f233cef4eeaf038f6ba>
- python39Packages.aws-xray-sdk <https://gist.github.com/1077cf0bbe5b615607ca3131925ff49b>
- python39Packages.boto3 <https://gist.github.com/334e76e5b3529630905651d8b572de7f>
- python39Packages.botocore <https://gist.github.com/be1d8d372a75ad9a1005a8c6a7ea8bf8>
- python39Packages.celery <https://gist.github.com/2e2c811dad7732a54c53ca9ee03e3c9d>
- python39Packages.certbot-dns-route53 <https://gist.github.com/3e5d564ad8ad7c5a15675c75c062814d>
- python39Packages.cfn-lint <https://gist.github.com/b454e94917a6509abf5e8489c9941e45>
- python39Packages.chalice <https://gist.github.com/0ef24254fcaf162be03a7626c1244de4>
- python39Packages.credstash <https://gist.github.com/b46ca4edcb072456a5842e25b998fe89>
- python39Packages.django-anymail <https://gist.github.com/97c618e66b47e10248646c7e1a197569>
- python39Packages.django-raster <https://gist.github.com/ff750c6403e288e3d9788b1055b6e872>
- python39Packages.djmail <https://gist.github.com/dc62534384589b97c6d99af5c0f8a7f1>
- python39Packages.ec2instanceconnectcli <https://gist.github.com/29b277f9697b5528e815e442dcd21a02>
- python39Packages.fiona <https://gist.github.com/c82f83becb16d225438fc08493dab888>
- python39Packages.flowlogs_reader <https://gist.github.com/5128572a9ea69fcf55b1d92a16464856>
- python39Packages.fs-s3fs <https://gist.github.com/1040b6898cea78940f7824848f25f2ab>
- python39Packages.hass-nabucasa <https://gist.github.com/8063b1b95e60ef85b2c30fdcbd4065ef>
- python39Packages.kombu <https://gist.github.com/1a487dd29ca2292cd20e9953ce290613>
- python39Packages.mapbox <https://gist.github.com/d53d3bbf805b965325049baad7798be8>
- python39Packages.moto <https://gist.github.com/93e7332b2c5dbd0532ddc747e548aed1>
- python39Packages.pycognito <https://gist.github.com/a7f79cedaad9538d060e26f521197245>
- python39Packages.pynamodb <https://gist.github.com/0f9be44bb3a1588ab788ddd1d94e1148>
- python39Packages.rasterio <https://gist.github.com/7035091b2fa279a0f6ab3a08e21c7a71>
- python39Packages.s3fs <https://gist.github.com/ad64c1094ff0f34ce6440ce2a136a5ce>
- python39Packages.s3transfer <https://gist.github.com/75829c9a02d960ef9775bc9647de37dd>
- python39Packages.sagemaker <https://gist.github.com/c3342c59aa6348c6552f4154e7ab9359>
- python39Packages.sapi-python-client <https://gist.github.com/4507d1bee21f91d5c004e148a9a5f9eb>
- python39Packages.scrapy <https://gist.github.com/038e9e73e6e75eb0771c342251862eb9>
- python39Packages.scrapy-deltafetch <https://gist.github.com/e6107a86e1b1727b517da374996e45e2>
- python39Packages.scrapy-fake-useragent <https://gist.github.com/781dc6b987a3f37d6dece639706f7a6e>
- python39Packages.scrapy-splash <https://gist.github.com/c499ceb0967b1661f1b6562e581042b1>
- python39Packages.serverlessrepo <https://gist.github.com/a0651399217044c65d5b88b14b648c53>
- python39Packages.slack-sdk <https://gist.github.com/0e273604bf8728657585b2a5bfe4cf96>
- python39Packages.slicedimage <https://gist.github.com/3ad8615934f342f7ca184ca5cfe4ec95>
- python39Packages.warrant <https://gist.github.com/1f3ab8c7c338237c6cdd45a779e410d9>
- s3bro <https://gist.github.com/abca536c0ced596b4c0cd42f166511f7>
- s4cmd <https://gist.github.com/b10f57a9c5927f4c713730d77e03f8a4>
- sourcehut.buildsrht <https://gist.github.com/0650c27dbd8e3d56182c979d0660b2be>
- sourcehut.dispatchsrht <https://gist.github.com/4ef240a574b1847f2c0c535cf20fd636>
- sourcehut.gitsrht <https://gist.github.com/a27ab7acffa287b634b1d4a91dd04aaa>
- sourcehut.hgsrht <https://gist.github.com/9b163a4418ea6445c491de1ee4bd96fa>
- sourcehut.hubsrht <https://gist.github.com/781d88d7ec26197855c992e9d9cedfcb>
- sourcehut.listssrht <https://gist.github.com/90f65f3b26167b71159326395f01f520>
- sourcehut.mansrht <https://gist.github.com/d79eaf30295cf0e558a76a08e834c272>
- sourcehut.metasrht <https://gist.github.com/b9695066b77beb3fc6c57216ff9b4f92>
- sourcehut.pastesrht <https://gist.github.com/27630b08fea35b8eed2a0de25bf853f1>
- sourcehut.todosrht <https://gist.github.com/796fefb1ea43c1810a73f2b73fa49318>
- ssm-session-manager-plugin <https://gist.github.com/691aab12459158cd956b7410c50514af>
- streamlit <https://gist.github.com/4511417c590e857f60725c44f2482872>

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
