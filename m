From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] awscli: 1.19.97 -> 1.20.25
Date: Sat, 21 Aug 2021 10:11:25 +0000
Message-ID: <134862.c903094249@nixpkgs.nixlore.dev>
In-Reply-To: <134862@nixpkgs.nixlore.dev>
References: <134862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134862#issuecomment-903094249
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134862` at d1699efa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- awscli2 <https://gist.github.com/62814d25e120cb2b45dae277caf2d0f8>
- checkov <https://gist.github.com/da42abbd961b43eb10459298a5a6c4a2>
- mlflow-server <https://gist.github.com/ae68be0a16a463f092e22540dd92adcc>
- nixops <https://gist.github.com/ce8427a68f45b45ffab00d5e31e48ee6>
- python38Packages.gradient <https://gist.github.com/d5d5adebb93cce9fb5461301c63bc91e>
- python38Packages.pathy <https://gist.github.com/3b6118e87a48f69f643f45cd61db428e>
- python38Packages.spacy <https://gist.github.com/1e7fa8dcbf4cb5ad5b6435a810c409fe>
- python38Packages.textacy <https://gist.github.com/035154d6c900e902cccbb315ce2d31da>
- python39Packages.gradient <https://gist.github.com/59956e4f6edc78bf265d2bbce474db64>
- python39Packages.pathy <https://gist.github.com/49e77fad820dcebb4f3f9ef3656f64a3>
- python39Packages.spacy <https://gist.github.com/263d0789e15011c4d60e15c5c67f1b84>
- python39Packages.textacy <https://gist.github.com/fa3e6ff7a8ce6ef19b51ee5b315170a8>

  11 packages skipped due to time constraints:

- awsebcli
- home-assistant
- lexicon
- python38Packages.slack-sdk
- python38Packages.spacy-transformers
- python39Packages.dependency-injector
- python39Packages.mypy-boto3-builder
- python39Packages.mypy-boto3-s3
- python39Packages.spacy-transformers
- python39Packages.tensorboardx
- ...

  136 packages built successfully:

- aws-adfs (python39Packages.aws-adfs)
- aws-google-auth
- aws-mfa
- aws-sam-cli
- awscli
- awslogs
- barman
- bash-my-aws
- buildbot (python39Packages.buildbot)
- buildbot-full (python39Packages.buildbot-full)
- buildbot-ui (python39Packages.buildbot-ui)
- certbot-full
- cloud-custodian
- credstash (python39Packages.credstash)
- deja-dup
- duplicity
- duply
- dvc-with-remotes
- elasticsearch-curator
- git-remote-codecommit
- iceshelf
- luigi
- mapproxy
- nimbo
- python38Packages.aiobotocore
- python38Packages.aws-adfs
- python38Packages.aws-sam-translator
- python38Packages.aws-xray-sdk
- python38Packages.boto3
- python38Packages.botocore
- python38Packages.buildbot
- python38Packages.buildbot-full
- python38Packages.buildbot-ui
- python38Packages.cartopy
- python38Packages.celery
- python38Packages.certbot-dns-route53
- python38Packages.cfn-lint
- python38Packages.chalice
- python38Packages.credstash
- python38Packages.dependency-injector
- python38Packages.django-anymail
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.ec2instanceconnectcli
- python38Packages.fiona
- python38Packages.flower
- python38Packages.flowlogs_reader
- python38Packages.fs-s3fs
- python38Packages.gensim
- python38Packages.geopandas
- python38Packages.hass-nabucasa
- python38Packages.mapbox
- python38Packages.moto
- python38Packages.mypy-boto3-builder
- python38Packages.mypy-boto3-s3
- python38Packages.osmnx
- python38Packages.pyathena
- python38Packages.pycognito
- python38Packages.pyhiveapi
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
- python38Packages.slicedimage
- python38Packages.smart-open
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python38Packages.tensorboardx
- python38Packages.warrant
- python39Packages.aiobotocore
- python39Packages.aws-sam-translator
- python39Packages.aws-xray-sdk
- python39Packages.boto3
- python39Packages.botocore
- python39Packages.cartopy
- python39Packages.celery
- python39Packages.certbot-dns-route53
- python39Packages.cfn-lint
- python39Packages.chalice
- python39Packages.django-anymail
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.ec2instanceconnectcli
- python39Packages.fiona
- python39Packages.flower
- python39Packages.flowlogs_reader
- python39Packages.fs-s3fs
- python39Packages.gensim
- python39Packages.geopandas
- python39Packages.hass-nabucasa
- python39Packages.mapbox
- python39Packages.moto
- python39Packages.osmnx
- python39Packages.pyathena
- python39Packages.pycognito
- python39Packages.pyhiveapi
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
- python39Packages.smart-open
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

Near pkgs/development/python-modules/botocore/default.nix:43:3:
```
   |
43 |   meta = with lib; {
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

Near pkgs/development/python-modules/boto3/default.nix:40:3:
```
   |
40 |   meta = {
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
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
