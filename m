From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.52 -> 1.19.55
Date: Wed, 21 Apr 2021 15:19:25 +0000
Message-ID: <120066.c824146479@nixpkgs.nixlore.dev>
In-Reply-To: <120066@nixpkgs.nixlore.dev>
References: <120066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120066#issuecomment-824146479
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120066` at ace3ea60 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- awsebcli
- mlflow-server
- python38Packages.flower
- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.flower
- python39Packages.geopandas
- python39Packages.osmnx

  5 packages failed to build:

- awscli2 <https://gist.github.com/7b056e7588b44120fd00e01886de282c>
- python38Packages.cartopy <https://gist.github.com/bb78ff406dc9587b6d0a17e647e8fd81>
- python38Packages.fiona <https://gist.github.com/da38449e4e2ebaee48ecce8a628af771>
- python39Packages.cartopy <https://gist.github.com/80306b892a5eae9a9b8b440ff75d6fc3>
- python39Packages.fiona <https://gist.github.com/8ea2ec6704ed65681897c534612fa93d>

  4 packages skipped due to time constraints:

- home-assistant
- python38Packages.tensorboardx
- python39Packages.tensorboardx
- tts

  115 packages built successfully:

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
- deja-dup
- duplicity
- duply
- dvc-with-remotes
- elasticsearch-curator
- git-remote-codecommit
- iceshelf
- lexicon
- luigi
- mapproxy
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
- python38Packages.django-anymail
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.ec2instanceconnectcli
- python38Packages.flowlogs_reader
- python38Packages.fs-s3fs
- python38Packages.gensim
- python38Packages.gradient
- python38Packages.hass-nabucasa
- python38Packages.kombu
- python38Packages.labelbox
- python38Packages.mapbox
- python38Packages.moto
- python38Packages.pycognito
- python38Packages.pynamodb
- python38Packages.rasterio
- python38Packages.s3fs
- python38Packages.s3transfer
- python38Packages.sagemaker
- python38Packages.sapi-python-client
- python38Packages.scrapy
- python38Packages.scrapy-deltafetch
- python38Packages.scrapy-fake-useragent
- python38Packages.scrapy-splash
- python38Packages.serverlessrepo
- python38Packages.slack-sdk
- python38Packages.slicedimage
- python38Packages.smart_open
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
- python39Packages.labelbox
- python39Packages.mapbox
- python39Packages.moto
- python39Packages.pycognito
- python39Packages.pynamodb
- python39Packages.rasterio
- python39Packages.s3fs
- python39Packages.s3transfer
- python39Packages.sagemaker
- python39Packages.sapi-python-client
- python39Packages.scrapy
- python39Packages.scrapy-deltafetch
- python39Packages.scrapy-fake-useragent
- python39Packages.scrapy-splash
- python39Packages.serverlessrepo
- python39Packages.slack-sdk
- python39Packages.slicedimage
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.warrant
- s3bro
- s4cmd
- snakemake
- sourcehut.buildsrht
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

Near pkgs/development/python-modules/s3transfer/default.nix:47:3:
```
   |
47 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/s3transfer/default.nix:50:0:
```
   |
50 |     description = "A library for managing Amazon S3 transfers";
   | ^
```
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
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120066` at ace3ea60 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- awsebcli
- mlflow-server
- python38Packages.flower
- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.flower
- python39Packages.geopandas
- python39Packages.osmnx

  1 package failed to build:

- awscli2 <https://gist.github.com/04f4b3ed400993282132f02cef5bdb99>

  1 package skipped due to time constraints:

- tts

  131 packages built successfully:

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
- deja-dup
- duplicity
- duply
- dvc-with-remotes
- elasticsearch-curator
- git-remote-codecommit
- home-assistant
- iceshelf
- lexicon
- luigi
- mapproxy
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
- python38Packages.kombu
- python38Packages.labelbox
- python38Packages.mapbox
- python38Packages.moto
- python38Packages.pycognito
- python38Packages.pynamodb
- python38Packages.rasterio
- python38Packages.s3fs
- python38Packages.s3transfer
- python38Packages.sagemaker
- python38Packages.sapi-python-client
- python38Packages.scrapy
- python38Packages.scrapy-deltafetch
- python38Packages.scrapy-fake-useragent
- python38Packages.scrapy-splash
- python38Packages.serverlessrepo
- python38Packages.slack-sdk
- python38Packages.slicedimage
- python38Packages.smart_open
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
- python39Packages.labelbox
- python39Packages.mapbox
- python39Packages.moto
- python39Packages.pycognito
- python39Packages.pynamodb
- python39Packages.rasterio
- python39Packages.s3fs
- python39Packages.s3transfer
- python39Packages.sagemaker
- python39Packages.sapi-python-client
- python39Packages.scrapy
- python39Packages.scrapy-deltafetch
- python39Packages.scrapy-fake-useragent
- python39Packages.scrapy-splash
- python39Packages.serverlessrepo
- python39Packages.slack-sdk
- python39Packages.slicedimage
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.tensorboardx
- python39Packages.warrant
- s3bro
- s4cmd
- snakemake
- sourcehut.buildsrht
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

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/s3transfer/default.nix:50:0:
```
   |
50 |     description = "A library for managing Amazon S3 transfers";
   | ^
```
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

Near pkgs/development/python-modules/s3transfer/default.nix:47:3:
```
   |
47 |   meta = with lib; {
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
Please exercise your independent judgement.
