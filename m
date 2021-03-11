From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.24 -> 1.19.25
Date: Thu, 11 Mar 2021 16:05:59 +0000
Message-ID: <115940.c796847235@nixpkgs.nixlore.dev>
In-Reply-To: <115940@nixpkgs.nixlore.dev>
References: <115940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115940#issuecomment-796847235
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115940` at 896aa191 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  1 package still failed to build (pre-existing failures on hydra):

- python38Packages.gradient <https://gist.github.com/28f1fc0bc2bc1eecaf2099f2c4fa1dcb>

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

- aws-adfs <https://gist.github.com/4222da7dbee6448f1f4c57ffbc09001c> (python38Packages.aws-adfs)
- aws-google-auth <https://gist.github.com/fba6b7881aa83e3e9d4423fcca82d805>
- aws-mfa <https://gist.github.com/bf85a1005ebbc474de4563db917b1e8e>
- aws-sam-cli <https://gist.github.com/f343bc47602f219a6edf9877070a500e>
- awscli <https://gist.github.com/fc40f3f3b7d2cf4b6be6061cbab124d3>
- awslogs <https://gist.github.com/cee363162e60878939d6da1726f44e4e>
- barman <https://gist.github.com/98c5a7312ea0353b28f1b123ed3cd90d>
- checkov <https://gist.github.com/4dfa6c084bf7ed44c9bc89c593a88a65>
- cloud-custodian <https://gist.github.com/fba23a9162024896fd301f61398acec2>
- credstash <https://gist.github.com/d276c7c8f863aae31c3a9744dbf4d849> (python38Packages.credstash)
- deja-dup <https://gist.github.com/f3d09c14df301bf43f5dc6b2de466967>
- duplicity <https://gist.github.com/d038461be810b15e9c7d9d83fee2f9e6>
- duply <https://gist.github.com/3bf636073c1870571e52ab331f78dc61>
- dvc-with-remotes <https://gist.github.com/f1a63644cbf6f3664f145ed51c269826>
- elasticsearch-curator <https://gist.github.com/105606a40e0454184e646c92658e9e5a>
- git-remote-codecommit <https://gist.github.com/faf46978e4869d6f7f58b5d7835f5d5b>
- home-assistant <https://gist.github.com/433722f438bedfe5e438005a1fd7d45c>
- iceshelf <https://gist.github.com/ff69a9cdbcb5382300919fb8c8f2c683>
- lexicon <https://gist.github.com/94aaa46529a22be7f1e7b9b699dece63>
- luigi <https://gist.github.com/03dac7290b8a86c282d045d36ca28e52>
- nixops <https://gist.github.com/91245b6d004541d363455552058c1b16>
- python38Packages.aiobotocore <https://gist.github.com/0fc92a5bc2bfe2c2bdc719432e974a4d>
- python38Packages.aws-sam-translator <https://gist.github.com/ae839ebd96482304a1dad15454ec283d>
- python38Packages.aws-xray-sdk <https://gist.github.com/f538e3d23ad0b9a6ae935c827b24dc2a>
- python38Packages.boto3 <https://gist.github.com/28a0091129b7c76c9446dee74ffa6c3d>
- python38Packages.botocore <https://gist.github.com/26a204988371c724ae0acc7ad5118e9a>
- python38Packages.celery <https://gist.github.com/8af534d312aaccdb61cf078ca1e6762e>
- python38Packages.certbot-dns-route53 <https://gist.github.com/d7addfad88f0a895e165a8df3447c2ae>
- python38Packages.cfn-lint <https://gist.github.com/4ff0041cfb012f71b94dcca014f22442>
- python38Packages.chalice <https://gist.github.com/3a8c6dc788ed601d526c8ccac0075dc3>
- python38Packages.django-anymail <https://gist.github.com/8bd6d34acb8cdcdec476c1c4c75ce50f>
- python38Packages.django-raster <https://gist.github.com/dc8d516ee5ebee17f8791ca5a330a4da>
- python38Packages.djmail <https://gist.github.com/c1b8a46e3650e9aec6881ef82a57c290>
- python38Packages.ec2instanceconnectcli <https://gist.github.com/85d501bd2c788f8b9e145de956efbbb2>
- python38Packages.flowlogs_reader <https://gist.github.com/590a1fcde2b5cac30b6fdc9cbfcf6d69>
- python38Packages.fs-s3fs <https://gist.github.com/5c201a7d9d154a2a6250e714d2a32953>
- python38Packages.gensim <https://gist.github.com/bdb2c6653c603543cc170ae1b05f3600>
- python38Packages.hass-nabucasa <https://gist.github.com/4863e98866652c6d1cf516a5b4ac07bd>
- python38Packages.kombu <https://gist.github.com/4d7ee3a369fdf24589290c4f4f65420b>
- python38Packages.mapbox <https://gist.github.com/ac9378d7f1f0e53aedf055ed5c740c41>
- python38Packages.moto <https://gist.github.com/bb08d9184de8fbc4dc5fc8f4fe6779fa>
- python38Packages.pycognito <https://gist.github.com/952d508b44424d100191350748fcd1b5>
- python38Packages.pynamodb <https://gist.github.com/f43b2450ef4726b7a985d0dfaee8d280>
- python38Packages.s3fs <https://gist.github.com/3f337f839fd52667a1a5b1894e81893f>
- python38Packages.s3transfer <https://gist.github.com/459cde64faa255e9124a9370525fecac>
- python38Packages.sagemaker <https://gist.github.com/ed7582648830b63bf2f0bb0e93aec5be>
- python38Packages.sapi-python-client <https://gist.github.com/f098b8a09aeb0268041bc6549205476c>
- python38Packages.scrapy <https://gist.github.com/2f9da7d910f159f1cb4bbd1512ecad45>
- python38Packages.scrapy-deltafetch <https://gist.github.com/26fa034c22ca7ffc9dc3efdd59b71d73>
- python38Packages.scrapy-fake-useragent <https://gist.github.com/760a6eb16c1ebd0c22b5a23abcc03d9c>
- python38Packages.scrapy-splash <https://gist.github.com/7372d4c62f8db63bf226fc780974d622>
- python38Packages.serverlessrepo <https://gist.github.com/c7944461f4693d6492bca2c59d7de079>
- python38Packages.slack-sdk <https://gist.github.com/5c9d89df37533b143ef749b55b76c8bb>
- python38Packages.slicedimage <https://gist.github.com/3b3a1c8022b81750a2f05d5495488be6>
- python38Packages.smart_open <https://gist.github.com/81fe68c68160387fd87329dc3ae94ae9>
- python38Packages.snowflake-connector-python <https://gist.github.com/92e46371d724492dc0984ca5ce59f6d9>
- python38Packages.snowflake-sqlalchemy <https://gist.github.com/ec378fb25389435d4eb01a82192268f7>
- python38Packages.warrant <https://gist.github.com/ff47d627efe271e7710bb0cb956210c6>
- python39Packages.aiobotocore <https://gist.github.com/99d028678a5fcaba706830c4405a7970>
- python39Packages.aws-adfs <https://gist.github.com/d31135866fd1b95c258b58bbb2301633>
- python39Packages.aws-sam-translator <https://gist.github.com/97551957d15ceaf562233e430d8e5ef0>
- python39Packages.aws-xray-sdk <https://gist.github.com/9740a749228db4eedf752aaefde5da16>
- python39Packages.boto3 <https://gist.github.com/fb9bdbdfe9bb441d1e46fc35bf295970>
- python39Packages.botocore <https://gist.github.com/8ff3ee796a597033cdbb71a774f65840>
- python39Packages.celery <https://gist.github.com/0dd3f714cb472e1ca22c4a2ce9788d35>
- python39Packages.certbot-dns-route53 <https://gist.github.com/8d0c391a5864f3658c8f3f15700dac64>
- python39Packages.cfn-lint <https://gist.github.com/4838ea55c72c9f91c5a9e706589ba818>
- python39Packages.chalice <https://gist.github.com/510fd61e211cced12ca979f6190ffc09>
- python39Packages.credstash <https://gist.github.com/e781672643799798141f1b56067109ee>
- python39Packages.django-anymail <https://gist.github.com/823e628b18a2483446b8df2911b2a186>
- python39Packages.django-raster <https://gist.github.com/00dd28a5208091b9a93d955d8add3da0>
- python39Packages.djmail <https://gist.github.com/3c886ca83b4f66c146bad0913bb4b6a0>
- python39Packages.ec2instanceconnectcli <https://gist.github.com/f0e94fe18a7215e52e74443c5b9e9337>
- python39Packages.flowlogs_reader <https://gist.github.com/8155e9f7b2ca22c16520e44b4a0ad100>
- python39Packages.fs-s3fs <https://gist.github.com/9a6f791d234956fc12642bf00d2c8763>
- python39Packages.hass-nabucasa <https://gist.github.com/f49041a1606d67073efad009b41efdb5>
- python39Packages.kombu <https://gist.github.com/ebd17cc3c5af2f9bd56192772d6a61b5>
- python39Packages.mapbox <https://gist.github.com/1c280b8f3b2c3074cbaca79cbd747700>
- python39Packages.moto <https://gist.github.com/3cbbaf0db55c2d3bdb7fcb003eef2c7a>
- python39Packages.pycognito <https://gist.github.com/be633770735aaade88d79ef0c159b17a>
- python39Packages.pynamodb <https://gist.github.com/df0df9239126427a7f691a9758369912>
- python39Packages.s3fs <https://gist.github.com/f0d1ff612dc3cfdf38fccec4effd5034>
- python39Packages.s3transfer <https://gist.github.com/2a8e2542a43b5273889353a3901bc25a>
- python39Packages.sagemaker <https://gist.github.com/47b6b99ec032f97b5bceb7c2cca207c2>
- python39Packages.sapi-python-client <https://gist.github.com/2749673772e697ea247c2c64ed8c9500>
- python39Packages.scrapy <https://gist.github.com/251278d031a2de1869a5774c68ff66d8>
- python39Packages.scrapy-deltafetch <https://gist.github.com/4cb0034414cdeaae901ef6f85c8502aa>
- python39Packages.scrapy-fake-useragent <https://gist.github.com/eb911717853245bd810030ebb6f0946f>
- python39Packages.scrapy-splash <https://gist.github.com/eda82f9412bd6ebc05b5a716c899e52c>
- python39Packages.serverlessrepo <https://gist.github.com/2ecd0467066abe558ba5f3487c99bbf8>
- python39Packages.slack-sdk <https://gist.github.com/a749660f178f5de21c8a5b3fcfb5b01d>
- python39Packages.slicedimage <https://gist.github.com/2411ef2b4a25662aaf97fdea22b12d77>
- python39Packages.warrant <https://gist.github.com/da8dc602760092f630fa090c7939f4cf>
- s3bro <https://gist.github.com/936d3ac7c22d02e1ce2e04b6183a4a14>
- s4cmd <https://gist.github.com/89a067a774f5a38010efdd0f04e9bd3c>
- sourcehut.buildsrht <https://gist.github.com/67623c3c2192022b3bdb5b38331bed55>
- sourcehut.dispatchsrht <https://gist.github.com/3ecb306de8dd0f46a94bf5e8e45fad44>
- sourcehut.gitsrht <https://gist.github.com/387c963ed12488041b06dab87453194f>
- sourcehut.hgsrht <https://gist.github.com/b6fb72322b95f78ce7bb16b67e16cea8>
- sourcehut.hubsrht <https://gist.github.com/34094438d89d57f24d6775960ad20818>
- sourcehut.listssrht <https://gist.github.com/7b94d1202d59069f1e4fc9902679615e>
- sourcehut.mansrht <https://gist.github.com/273a83ddb5262ff41e62132e7b8e77ab>
- sourcehut.metasrht <https://gist.github.com/488f268cdf2d766364da3da460b490eb>
- sourcehut.pastesrht <https://gist.github.com/202912d96705c16d47d52b1f4a5a4f91>
- sourcehut.todosrht <https://gist.github.com/98bc64a7541a7bf2adf4a5348a6151a3>
- streamlit <https://gist.github.com/9fc327b0e7a34b1a419eaace8df59db8>

--------

Result of `nixpkgs-review pr 115940` at 896aa191 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  1 package still failed to build (pre-existing failures on hydra):

- python38Packages.gradient <https://gist.github.com/a6facb9c7d4abef6aaea697c40040203>

  3 packages skipped due to time constraints:

- python38Packages.tensorboardx
- python39Packages.tensorboardx
- tts

  118 packages built successfully:

- aws-adfs <https://gist.github.com/86cff8a6e6412741e713896bd6096af4> (python38Packages.aws-adfs)
- aws-google-auth <https://gist.github.com/2bbc05dc25ed6ecb976a0671b4fbdcf5>
- aws-mfa <https://gist.github.com/c2a02adcfefc63c5b33069781e115e51>
- aws-sam-cli <https://gist.github.com/1b47aaa1223c01b095269cd190020ea3>
- awscli <https://gist.github.com/cfb8c5f46a63f377725739647b52e72e>
- awslogs <https://gist.github.com/cd7d9c91d116ece87a9e0cda1b1f9aa3>
- barman <https://gist.github.com/1b56100372e3571ee9a693a2abd76237>
- bash-my-aws <https://gist.github.com/21a8c4a699635430fd2eed923e747083>
- buildbot <https://gist.github.com/d99fda9de4d1e47a0a16775866cc82ae> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/96bb3fa438c05d3394212926a3b75690> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/137794c2858e16a35860af95c06607ee> (python38Packages.buildbot-ui)
- certbot-full
- checkov <https://gist.github.com/1704c1e366802065d07a917efb707919>
- cloud-custodian <https://gist.github.com/0a0fcb5fde7e965f64c15bd13dbb62d4>
- credstash <https://gist.github.com/efb1e1c2831312fc4faea991eaba59eb> (python38Packages.credstash)
- deja-dup <https://gist.github.com/f17b30cd0e9b744fff2a3fbe0f1eda69>
- duplicity <https://gist.github.com/573decff2518a00dd4951b49f0609847>
- duply <https://gist.github.com/0aa1583def48106e5f824772ec18ac2f>
- dvc-with-remotes <https://gist.github.com/e509fe76c150e891bdd1d08ce4135fb9>
- elasticsearch-curator <https://gist.github.com/62ae4a7fe82d140e322a39b701a2a72c>
- git-remote-codecommit <https://gist.github.com/c76277b6737121c07509f8586868e4c0>
- home-assistant <https://gist.github.com/57be04579ec04827b9f8cda6bbb852be>
- iceshelf <https://gist.github.com/4b2bd917c0c136a09057337e3220cb65>
- lexicon <https://gist.github.com/83177b5e3407aebdee61dc3b354201ed>
- luigi <https://gist.github.com/fd63d4f34cae81dcb08184b6cbbe8350>
- mapproxy <https://gist.github.com/2db10e179e0361346efab393d919be1d>
- nixops <https://gist.github.com/17cacca7f66fe8b0fe788513b283d0c8>
- python38Packages.aiobotocore <https://gist.github.com/cf1100c31cb30b64bf73d8fc2db17db9>
- python38Packages.aws-sam-translator <https://gist.github.com/be28d2baa03425ff3c2bcbcec5c9621e>
- python38Packages.aws-xray-sdk <https://gist.github.com/cb7e25801a7d493ee6abbfde1d711073>
- python38Packages.boto3 <https://gist.github.com/47f8389dfd7a5fd9f951e9a1d9318b8b>
- python38Packages.botocore <https://gist.github.com/3be3e3ad28266fc26b4673eb4cfec0f3>
- python38Packages.celery <https://gist.github.com/97bacfbed101591b848410f773b5a5d9>
- python38Packages.certbot-dns-route53 <https://gist.github.com/7438a5e1f6eada37b92d334a5bd69640>
- python38Packages.cfn-lint <https://gist.github.com/67561a7f40a8066231e7832ac2687afd>
- python38Packages.chalice <https://gist.github.com/bed24f1f70ed9c0c8f233361669384ce>
- python38Packages.django-anymail <https://gist.github.com/ac9b7f7d4ff6a6de250269bc9f3caa5d>
- python38Packages.django-raster <https://gist.github.com/26eb7f1f0e71f4a5850b8e784d2aa6f1>
- python38Packages.djmail <https://gist.github.com/21189416cc96dd1bc443487b07071016>
- python38Packages.ec2instanceconnectcli <https://gist.github.com/1d744758b2cdbc3ede1df2aaff654eaf>
- python38Packages.fiona <https://gist.github.com/6e9a8c4ddcdf7dea00251dfc9d344dd3>
- python38Packages.flowlogs_reader <https://gist.github.com/3f25c617364194946b6d8be0313d41f9>
- python38Packages.fs-s3fs <https://gist.github.com/167230c14dac1c2cab8c970a11c94119>
- python38Packages.gensim <https://gist.github.com/7a6120a22b5d2b5d73671ca83f960a62>
- python38Packages.hass-nabucasa <https://gist.github.com/f2ed2307cb6f2d6990a1a944b845587a>
- python38Packages.kombu <https://gist.github.com/4e4aafaa4cf1154c2af64a59d5762c0a>
- python38Packages.labelbox <https://gist.github.com/eefb22c6f614f2be33d1fa6e9c76fbaa>
- python38Packages.mapbox <https://gist.github.com/1c2dd489332e7187ac9490f37232b862>
- python38Packages.moto <https://gist.github.com/957d25238ac46dcec0daaeb4bdd5fc67>
- python38Packages.pycognito <https://gist.github.com/8af92702c81275d7f84fc5e8232c7d1c>
- python38Packages.pynamodb <https://gist.github.com/bec0d358f735a0a1a5920abc91657b89>
- python38Packages.rasterio <https://gist.github.com/a41e78b38328288ba2e5cb0c9dffdabd>
- python38Packages.s3fs <https://gist.github.com/78973d377673431f0a899b4206ab6a12>
- python38Packages.s3transfer <https://gist.github.com/bf1c84ffb0c5ef3073b21ad3fc82d481>
- python38Packages.sagemaker <https://gist.github.com/e77e7cc4190d6451c8ee94933e1c225a>
- python38Packages.sapi-python-client <https://gist.github.com/489c54505c5dbfa28336b250a1a62788>
- python38Packages.scrapy <https://gist.github.com/eb765d83f96fa44849feb3e6e9b31c55>
- python38Packages.scrapy-deltafetch <https://gist.github.com/f5f123c26bbe8f1ee234fe24190a203c>
- python38Packages.scrapy-fake-useragent <https://gist.github.com/25dbb6a2207c8d901fb406569e60a288>
- python38Packages.scrapy-splash <https://gist.github.com/db04a5115eb374235f5f35e16421733c>
- python38Packages.serverlessrepo <https://gist.github.com/a120b7633622d0d970860895d52ddd8b>
- python38Packages.slack-sdk <https://gist.github.com/8800b44a0422d3de3c6310cb628fb9fe>
- python38Packages.slicedimage <https://gist.github.com/ac66e23f4426d87f26e87179f2be14af>
- python38Packages.smart_open <https://gist.github.com/54cb6962b4ca98d8de9d22c1e0cce1b7>
- python38Packages.snowflake-connector-python <https://gist.github.com/80ed7c2d539faa6dac5d54535504a0d5>
- python38Packages.snowflake-sqlalchemy <https://gist.github.com/cd4e226dedbbcdcee319828f1f99cc18>
- python38Packages.warrant <https://gist.github.com/b408771b02af8fb80da023e74753d7ef>
- python39Packages.aiobotocore <https://gist.github.com/6127dbb6f32cee90b3243cee7d3be3cc>
- python39Packages.aws-adfs <https://gist.github.com/7e4fdedd67a509261f6d2576f1754174>
- python39Packages.aws-sam-translator <https://gist.github.com/123b26d4fd15cc493696666fdb5512f8>
- python39Packages.aws-xray-sdk <https://gist.github.com/6feb898f286478b2675466d988f9aa0e>
- python39Packages.boto3 <https://gist.github.com/c71b677f540eff2ed092306b98fd4159>
- python39Packages.botocore <https://gist.github.com/f352324c28acb64995251917215841f1>
- python39Packages.celery <https://gist.github.com/8e952219b86e9acee01b63ca204381d4>
- python39Packages.certbot-dns-route53 <https://gist.github.com/4a0b24e17bb8d1cc9b732063fe24fa80>
- python39Packages.cfn-lint <https://gist.github.com/d61dff60a38d0eb8f07b4febcdf8e48a>
- python39Packages.chalice <https://gist.github.com/fefd9dd6979dfdac8a5b8da1e8e44900>
- python39Packages.credstash <https://gist.github.com/264469b74a51cc3bc32460bf893225f2>
- python39Packages.django-anymail <https://gist.github.com/f62c74889233417574bbda3782116b44>
- python39Packages.django-raster <https://gist.github.com/27db43eef46be9c2af16d3a372b2011d>
- python39Packages.djmail <https://gist.github.com/1cb06eaba6c0bf84537a7cffb8e34af6>
- python39Packages.ec2instanceconnectcli <https://gist.github.com/4cf035008a7f531377d373b2b30da082>
- python39Packages.fiona <https://gist.github.com/753f278b87805974b1e2dd12a279bdd5>
- python39Packages.flowlogs_reader <https://gist.github.com/1c1f16d2f95fdb675e34eed3e2985266>
- python39Packages.fs-s3fs <https://gist.github.com/b18fb96b9f85677498ff1e5e1f441853>
- python39Packages.hass-nabucasa <https://gist.github.com/3f4e60ec3e3f566cefe1976366642714>
- python39Packages.kombu <https://gist.github.com/b892bb5100131af236f7086f8b00f8f9>
- python39Packages.mapbox <https://gist.github.com/b65cdc2842c55d5ccbbe904c33806dc9>
- python39Packages.moto <https://gist.github.com/41d7b73b357eb1b28b0815237c4b2e0b>
- python39Packages.pycognito <https://gist.github.com/90f5d76e628b441e99685a71e2c41793>
- python39Packages.pynamodb <https://gist.github.com/c69daa299b799e85a79f0547487e0848>
- python39Packages.rasterio <https://gist.github.com/1d753a027db55d1e983999c54404c26d>
- python39Packages.s3fs <https://gist.github.com/1c731d2a86e6a59ae3a44049b428b39c>
- python39Packages.s3transfer <https://gist.github.com/96db4d6f6392e1d59e6727d6aecf7921>
- python39Packages.sagemaker <https://gist.github.com/ed653c6deaf5f2550d68833fccb2d60d>
- python39Packages.sapi-python-client <https://gist.github.com/6a4ac1dded9fed9b20f4146b639fd1ca>
- python39Packages.scrapy <https://gist.github.com/e21ca23056779acea7fdeb6b6b869a9a>
- python39Packages.scrapy-deltafetch <https://gist.github.com/2b26607495a18bc3fa1d632a88428cd2>
- python39Packages.scrapy-fake-useragent <https://gist.github.com/8b6f2af05e40b02755fc8ffd514b7daf>
- python39Packages.scrapy-splash <https://gist.github.com/664130f4d6b590312edbbe5e59ad3b5f>
- python39Packages.serverlessrepo <https://gist.github.com/19552ce08a011638de484ebdb71079ed>
- python39Packages.slack-sdk <https://gist.github.com/e8ab9d37032882894cfdec8fd8194f53>
- python39Packages.slicedimage <https://gist.github.com/a66865674199c9c8f037346c97ebfb7d>
- python39Packages.warrant <https://gist.github.com/5cc941a2a75fc2f8689bc31d22930020>
- s3bro <https://gist.github.com/729a501d8b5aa106abc183129e577b4a>
- s4cmd <https://gist.github.com/145c79671ec34bbd98881d98ce3bfcc0>
- sourcehut.buildsrht <https://gist.github.com/fa87e0a7f378a8f01b7b660520800a80>
- sourcehut.dispatchsrht <https://gist.github.com/fdcdc522c38f7599e1cc356ecf9d72cb>
- sourcehut.gitsrht <https://gist.github.com/016ffd48e4daf82a1dc83efd008d0f4b>
- sourcehut.hgsrht <https://gist.github.com/68048715bca601f75cc360bc70c5ed66>
- sourcehut.hubsrht <https://gist.github.com/0b0254403b20629f8518d56b9fc9c67c>
- sourcehut.listssrht <https://gist.github.com/62aac279734089a6591d8510de2edd4e>
- sourcehut.mansrht <https://gist.github.com/4b9becb9a9785100d9646e3db52c1e88>
- sourcehut.metasrht <https://gist.github.com/08a58c10c51fef457dd6a6326cdceb90>
- sourcehut.pastesrht <https://gist.github.com/e0b49f8035ac06cebf278eb81892be1f>
- sourcehut.todosrht <https://gist.github.com/22ba750dd619116661fc927120016148>
- ssm-session-manager-plugin <https://gist.github.com/51750ad48f1ccdad368d2c08b7dfbb64>
- streamlit <https://gist.github.com/dbdf55c1ace1e856f138fa181b3aec95>
