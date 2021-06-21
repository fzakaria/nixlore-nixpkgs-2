From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.mypy-boto3-builder: 4.14.1 -> 4.18.3
Date: Mon, 21 Jun 2021 03:54:58 +0000
Message-ID: <127564.c864705642@nixpkgs.nixlore.dev>
In-Reply-To: <127564@nixpkgs.nixlore.dev>
References: <127564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127564#issuecomment-864705642
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127564` at 9dbe8db1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy

  8 packages failed to build:

- mlflow-server <https://gist.github.com/878a748782c8f47247c6a65706a64ced>
- python38Packages.fiona <https://gist.github.com/96357d073dfe1c576702b7dc550d8901>
- python38Packages.flower <https://gist.github.com/f42a303a36830726296f822b50b02b2f>
- python39Packages.cartopy <https://gist.github.com/cf21a3ada5c81b46e7822b7f94778391>
- python39Packages.fiona <https://gist.github.com/e5f7068d70f66d5ac1b1740987289cef>
- python39Packages.flower <https://gist.github.com/4d9358a63ce6e6771e9d5664af92685f>
- python39Packages.geopandas <https://gist.github.com/83642700f49695c1bc785ebad10882e9>
- python39Packages.osmnx <https://gist.github.com/bc8e8e26532b4b6e4ed457f48563ab7c>

  21 packages skipped due to time constraints:

- awsebcli
- deja-dup
- duplicity
- duply
- home-assistant
- lexicon
- python38Packages.cartopy
- python38Packages.dependency-injector
- python38Packages.gensim
- python38Packages.geopandas
- ...

  111 packages built successfully:

- aws-adfs (python38Packages.aws-adfs)
- aws-google-auth
- aws-mfa
- aws-sam-cli
- awscli
- awslogs
- barman
- checkov
- cloud-custodian
- credstash (python38Packages.credstash)
- dvc-with-remotes
- elasticsearch-curator
- git-remote-codecommit
- iceshelf
- luigi
- mapproxy
- nimbo
- python38Packages.aiobotocore
- python38Packages.aws-sam-translator
- python38Packages.aws-xray-sdk
- python38Packages.boto3
- python38Packages.botocore
- python38Packages.celery
- python38Packages.certbot-dns-route53
- python38Packages.cfn-lint
- python38Packages.chalice
- python38Packages.django-anymail
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.ec2instanceconnectcli
- python38Packages.flowlogs_reader
- python38Packages.fs-s3fs
- python38Packages.gradient
- python38Packages.hass-nabucasa
- python38Packages.kombu
- python38Packages.mapbox
- python38Packages.moto
- python38Packages.mypy-boto3-builder
- python38Packages.mypy-boto3-s3
- python38Packages.pathy
- python38Packages.pyathena
- python38Packages.pycognito
- python38Packages.pyhiveapi
- python38Packages.pynamodb
- python38Packages.s3fs
- python38Packages.s3transfer
- python38Packages.sagemaker
- python38Packages.sapi-python-client
- python38Packages.scrapy
- python38Packages.scrapy-deltafetch
- python38Packages.scrapy-fake-useragent
- python38Packages.scrapy-splash
- python38Packages.serverlessrepo
- python38Packages.smart-open
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python38Packages.warrant
- python39Packages.aiobotocore
- python39Packages.aws-adfs
- python39Packages.aws-sam-translator
- python39Packages.aws-xray-sdk
- python39Packages.boto3
- python39Packages.botocore
- python39Packages.celery
- python39Packages.certbot-dns-route53
- python39Packages.cfn-lint
- python39Packages.chalice
- python39Packages.credstash
- python39Packages.django-anymail
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.ec2instanceconnectcli
- python39Packages.flowlogs_reader
- python39Packages.fs-s3fs
- python39Packages.gradient
- python39Packages.hass-nabucasa
- python39Packages.kombu
- python39Packages.mapbox
- python39Packages.moto
- python39Packages.mypy-boto3-builder
- python39Packages.mypy-boto3-s3
- python39Packages.pyathena
- python39Packages.pycognito
- python39Packages.pynamodb
- python39Packages.s3fs
- python39Packages.s3transfer
- python39Packages.sagemaker
- python39Packages.sapi-python-client
- python39Packages.scrapy
- python39Packages.scrapy-deltafetch
- python39Packages.scrapy-fake-useragent
- python39Packages.scrapy-splash
- python39Packages.serverlessrepo
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.warrant
- s3bro
- s4cmd
- snakemake
- sourcehut.buildsrht
- sourcehut.coresrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht
- streamlit

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/botocore/default.nix:43:3:
```
   |
43 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/boto3/default.nix:40:3:
```
   |
40 |   meta = {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 127564` at 9dbe8db1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages failed to build:

- buildbot <https://gist.github.com/be2afb3ac90171c9da52b8f2308bb845> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/a850e5e8c1bbf11e49a127e0dbe22a97> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/9dca3b5e3340e0a9ab9a3bede07bc20b> (python38Packages.buildbot-ui)
- mlflow-server <https://gist.github.com/0bd987353fc65d5b800815832f087948>
- python38Packages.flower <https://gist.github.com/c0207aa1b0410172108c04a191114f6e>
- python38Packages.geopandas <https://gist.github.com/334c5e5a19939407d12b6e0ba433faf1>
- python38Packages.osmnx <https://gist.github.com/55c98968adfa7c6e3345aa9aafc849b9>
- python39Packages.buildbot <https://gist.github.com/8206e9298577590fe0a848df769901f0>
- python39Packages.buildbot-full <https://gist.github.com/839a82c6914c2b5c2abd20d64dbfdd37>
- python39Packages.buildbot-ui <https://gist.github.com/a37fddccdd6a9b9f07ae8a913edb9ace>
- python39Packages.flower <https://gist.github.com/446c12bff32863a9f6a7997f894a03b0>
- python39Packages.geopandas <https://gist.github.com/89a11b2e302c46aa50e5596c748a4bdc>
- python39Packages.osmnx <https://gist.github.com/78377fdab8b9cefa7f230c6b5934dccb>

  24 packages skipped due to time constraints:

- awsebcli
- deja-dup
- duplicity
- duply
- home-assistant
- lexicon
- python38Packages.cartopy
- python38Packages.dependency-injector
- python38Packages.gensim
- python38Packages.rasterio
- ...

  115 packages built successfully:

- aws-adfs (python38Packages.aws-adfs)
- aws-google-auth
- aws-mfa
- aws-sam-cli
- awscli
- awslogs
- barman
- bash-my-aws
- certbot-full
- checkov
- cloud-custodian
- credstash (python38Packages.credstash)
- dvc-with-remotes
- elasticsearch-curator
- git-remote-codecommit
- iceshelf
- luigi
- mapproxy
- nimbo
- python38Packages.aiobotocore
- python38Packages.aws-sam-translator
- python38Packages.aws-xray-sdk
- python38Packages.boto3
- python38Packages.botocore
- python38Packages.celery
- python38Packages.certbot-dns-route53
- python38Packages.cfn-lint
- python38Packages.chalice
- python38Packages.django-anymail
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.ec2instanceconnectcli
- python38Packages.fiona
- python38Packages.flowlogs_reader
- python38Packages.fs-s3fs
- python38Packages.gradient
- python38Packages.hass-nabucasa
- python38Packages.kombu
- python38Packages.mapbox
- python38Packages.moto
- python38Packages.mypy-boto3-builder
- python38Packages.mypy-boto3-s3
- python38Packages.pathy
- python38Packages.pyathena
- python38Packages.pycognito
- python38Packages.pyhiveapi
- python38Packages.pynamodb
- python38Packages.s3fs
- python38Packages.s3transfer
- python38Packages.sagemaker
- python38Packages.sapi-python-client
- python38Packages.serverlessrepo
- python38Packages.slicedimage
- python38Packages.smart-open
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python38Packages.warrant
- python39Packages.aiobotocore
- python39Packages.aws-adfs
- python39Packages.aws-sam-translator
- python39Packages.aws-xray-sdk
- python39Packages.boto3
- python39Packages.botocore
- python39Packages.celery
- python39Packages.certbot-dns-route53
- python39Packages.cfn-lint
- python39Packages.chalice
- python39Packages.credstash
- python39Packages.dependency-injector
- python39Packages.django-anymail
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.ec2instanceconnectcli
- python39Packages.fiona
- python39Packages.flowlogs_reader
- python39Packages.fs-s3fs
- python39Packages.gradient
- python39Packages.hass-nabucasa
- python39Packages.kombu
- python39Packages.mapbox
- python39Packages.moto
- python39Packages.mypy-boto3-builder
- python39Packages.mypy-boto3-s3
- python39Packages.pyathena
- python39Packages.pycognito
- python39Packages.pynamodb
- python39Packages.s3fs
- python39Packages.s3transfer
- python39Packages.sagemaker
- python39Packages.sapi-python-client
- python39Packages.scrapy
- python39Packages.scrapy-deltafetch
- python39Packages.scrapy-fake-useragent
- python39Packages.scrapy-splash
- python39Packages.serverlessrepo
- python39Packages.slicedimage
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.warrant
- s3bro
- s4cmd
- snakemake
- sourcehut.buildsrht
- sourcehut.coresrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht
- ssm-session-manager-plugin
- streamlit

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/boto3/default.nix:40:3:
```
   |
40 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/botocore/default.nix:43:3:
```
   |
43 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
