From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.mypy-boto3-builder: 4.12.0 -> 4.14.1
Date: Tue, 08 Jun 2021 07:29:19 +0000
Message-ID: <126162.c856529099@nixpkgs.nixlore.dev>
In-Reply-To: <126162@nixpkgs.nixlore.dev>
References: <126162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126162#issuecomment-856529099
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126162` at 5e10deb7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- awsebcli <https://gist.github.com/f9d00394dd65c45f26d88a20be97862e>
- mlflow-server <https://gist.github.com/df31a1cc81bcf8d90cfbedfdb6313c8d>
- python38Packages.flower <https://gist.github.com/be8763cea998f2bb482c049b8c8de8b7>
- python38Packages.geopandas <https://gist.github.com/ad1c34d843c8b3b8fae5aa79b584f9bf>
- python38Packages.osmnx <https://gist.github.com/7e4d97813d5860279861fe28531fae42>
- python39Packages.flower <https://gist.github.com/ce3ba6c1cfc8e9d13711804ed6281153>
- python39Packages.geopandas <https://gist.github.com/d3cd72d7b0ac289c58f8794d814380c2>
- python39Packages.osmnx <https://gist.github.com/5f3e09989baf5f1fdc9d9514434371ca>

  22 packages skipped due to time constraints:

- deja-dup
- duplicity
- duply
- home-assistant
- lexicon
- python38Packages.rasterio
- python38Packages.scrapy
- python38Packages.scrapy-deltafetch
- python38Packages.scrapy-fake-useragent
- python38Packages.scrapy-splash
- ...

  124 packages built successfully:

- aws-adfs (python38Packages.aws-adfs)
- aws-google-auth
- aws-mfa
- aws-sam-cli
- awscli
- awslogs
- barman
- bash-my-aws
- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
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
- nixops
- python38Packages.aiobotocore
- python38Packages.aws-sam-translator
- python38Packages.aws-xray-sdk
- python38Packages.boto3
- python38Packages.botocore
- python38Packages.cartopy
- python38Packages.celery
- python38Packages.certbot-dns-route53
- python38Packages.cfn-lint
- python38Packages.chalice
- python38Packages.dependency-injector
- python38Packages.django-anymail
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.ec2instanceconnectcli
- python38Packages.fiona
- python38Packages.flowlogs_reader
- python38Packages.fs-s3fs
- python38Packages.gensim
- python38Packages.gradient
- python38Packages.hass-nabucasa
- python38Packages.itemloaders
- python38Packages.kombu
- python38Packages.mapbox
- python38Packages.moto
- python38Packages.mypy-boto3-builder
- python38Packages.mypy-boto3-s3
- python38Packages.parsel
- python38Packages.pathy
- python38Packages.pycognito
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
- python38Packages.tensorboardx
- python38Packages.warrant
- python39Packages.aiobotocore
- python39Packages.aws-adfs
- python39Packages.aws-sam-translator
- python39Packages.aws-xray-sdk
- python39Packages.boto3
- python39Packages.botocore
- python39Packages.buildbot
- python39Packages.buildbot-full
- python39Packages.buildbot-ui
- python39Packages.cartopy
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
- python39Packages.itemloaders
- python39Packages.kombu
- python39Packages.mapbox
- python39Packages.moto
- python39Packages.mypy-boto3-builder
- python39Packages.mypy-boto3-s3
- python39Packages.parsel
- python39Packages.pycognito
- python39Packages.pynamodb
- python39Packages.s3fs
- python39Packages.s3transfer
- python39Packages.sagemaker
- python39Packages.sapi-python-client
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

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/s3transfer/default.nix:46:3:
```
   |
46 |   meta = with lib; {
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
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/boto3/default.nix:40:3:
```
   |
40 |   meta = {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/s3transfer/default.nix:49:0:
```
   |
49 |     description = "A library for managing Amazon S3 transfers";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126162` at 5e10deb7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy

  11 packages failed to build:

- mlflow-server <https://gist.github.com/7d4574c32321e7d638fd2cface31964d>
- python38Packages.cartopy <https://gist.github.com/26d62fe9b053c9fdc972727967737be7>
- python38Packages.fiona <https://gist.github.com/9df02f0788be9abc1eabfcacc8cf2ad3>
- python38Packages.flower <https://gist.github.com/5f38e613af7c3977ff9b3cc20401ba8b>
- python38Packages.geopandas <https://gist.github.com/f791daaf6f05e5407e07e5140fd726a0>
- python38Packages.osmnx <https://gist.github.com/327ed541b465f876ce73b9990134814d>
- python39Packages.cartopy <https://gist.github.com/f8b1de146c4c0f6afa8dbcdff9810b4f>
- python39Packages.fiona <https://gist.github.com/ea80a3c753fe467a46d86e48cee9e479>
- python39Packages.flower <https://gist.github.com/33ba6509334c515e70f565496e4ed72f>
- python39Packages.geopandas <https://gist.github.com/88af3a34f76f41f31aa6e33281d39a6e>
- python39Packages.osmnx <https://gist.github.com/6486ea794fab338cd9438f21c1b5716d>

  19 packages skipped due to time constraints:

- awsebcli
- deja-dup
- duplicity
- duply
- home-assistant
- lexicon
- python38Packages.scrapy
- python38Packages.scrapy-deltafetch
- python38Packages.scrapy-fake-useragent
- python38Packages.scrapy-splash
- ...

  112 packages built successfully:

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
- nixops
- python38Packages.aiobotocore
- python38Packages.aws-sam-translator
- python38Packages.aws-xray-sdk
- python38Packages.boto3
- python38Packages.botocore
- python38Packages.celery
- python38Packages.certbot-dns-route53
- python38Packages.cfn-lint
- python38Packages.chalice
- python38Packages.dependency-injector
- python38Packages.django-anymail
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.ec2instanceconnectcli
- python38Packages.flowlogs_reader
- python38Packages.fs-s3fs
- python38Packages.gensim
- python38Packages.gradient
- python38Packages.hass-nabucasa
- python38Packages.itemloaders
- python38Packages.kombu
- python38Packages.mapbox
- python38Packages.moto
- python38Packages.mypy-boto3-builder
- python38Packages.mypy-boto3-s3
- python38Packages.parsel
- python38Packages.pathy
- python38Packages.pycognito
- python38Packages.pynamodb
- python38Packages.rasterio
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
- python39Packages.flowlogs_reader
- python39Packages.fs-s3fs
- python39Packages.gradient
- python39Packages.hass-nabucasa
- python39Packages.itemloaders
- python39Packages.kombu
- python39Packages.mapbox
- python39Packages.moto
- python39Packages.mypy-boto3-builder
- python39Packages.mypy-boto3-s3
- python39Packages.parsel
- python39Packages.pycognito
- python39Packages.pynamodb
- python39Packages.rasterio
- python39Packages.s3fs
- python39Packages.s3transfer
- python39Packages.sagemaker
- python39Packages.sapi-python-client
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
- streamlit

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/s3transfer/default.nix:46:3:
```
   |
46 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/s3transfer/default.nix:49:0:
```
   |
49 |     description = "A library for managing Amazon S3 transfers";
   | ^
```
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
