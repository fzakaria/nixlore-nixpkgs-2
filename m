From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.39 -> 1.19.40
Date: Tue, 30 Mar 2021 17:17:26 +0000
Message-ID: <118082.c810435682@nixpkgs.nixlore.dev>
In-Reply-To: <118082@nixpkgs.nixlore.dev>
References: <118082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118082#issuecomment-810435682
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118082` at 5931d2e2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  2 packages failed to build:

- python38Packages.certbot-dns-route53 <https://gist.github.com/bff7358d316d39bc4344de490b633b57>
- python39Packages.certbot-dns-route53 <https://gist.github.com/5e6b79f693c8619466179f919f942132>

  10 packages skipped due to time constraints:

- mapproxy
- python38Packages.fiona
- python38Packages.labelbox
- python38Packages.rasterio
- python38Packages.tensorboardx
- python39Packages.fiona
- python39Packages.labelbox
- python39Packages.rasterio
- python39Packages.tensorboardx
- tts

  110 packages built successfully:

- aws-adfs (python38Packages.aws-adfs)
- aws-google-auth
- aws-mfa
- aws-sam-cli
- awscli
- awscli2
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
- home-assistant
- iceshelf
- lexicon
- luigi
- nixops
- python38Packages.aiobotocore
- python38Packages.aws-sam-translator
- python38Packages.aws-xray-sdk
- python38Packages.boto3
- python38Packages.botocore
- python38Packages.celery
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
- python38Packages.mapbox
- python38Packages.moto
- python38Packages.pycognito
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
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118082` at 5931d2e2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

  3 packages failed to build:

- certbot-full <https://gist.github.com/44295a1f7b1b80afe3737d88e46a7626>
- python38Packages.certbot-dns-route53 <https://gist.github.com/4cef894c3f67ee73b9939f98a22d0e32>
- python39Packages.certbot-dns-route53 <https://gist.github.com/699d68c973b21e1a7c203c642ce37be4>

  1 package skipped due to time constraints:

- tts

  127 packages built successfully:

- aws-adfs (python38Packages.aws-adfs)
- aws-google-auth
- aws-mfa
- aws-sam-cli
- awscli
- awscli2
- awslogs
- barman
- bash-my-aws
- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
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
- python38Packages.celery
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
- python39Packages.celery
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
Please exercise your independent judgement.
