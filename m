From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] remove unused inputs, remove stale substituteInPlace, other cleanups
Date: Tue, 23 Feb 2021 19:14:58 +0000
Message-ID: <114121.c784445314@nixpkgs.nixlore.dev>
In-Reply-To: <114121@nixpkgs.nixlore.dev>
References: <114121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114121#issuecomment-784445314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114121` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- mlflow-server
- python37Packages.flower
- python38Packages.flower
- python39Packages.flower
- python39Packages.tensorboardx

  14 packages failed to build and already failed to build on hydra master:

- python37Packages.descartes: plain log <https://termbin.com/h3xr>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/d528a7c807211a388f5d6b08a8996731/raw/index.html>
- python37Packages.geopandas: log was empty
- python37Packages.osmnx: log was empty
- python38Packages.descartes: plain log <https://termbin.com/nufp>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/105d832dbdcb0909621175e310b1d616/raw/index.html>
- python38Packages.geopandas: log was empty
- python38Packages.osmnx: log was empty
- python39Packages.aplpy: log was empty
- python39Packages.basemap: plain log <https://termbin.com/gvy8u>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/e03b9231b5f4b884e420efef86e82c61/raw/index.html>
- python39Packages.descartes: plain log <https://termbin.com/yrmc>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/280d1b34428fb54afa1d33fa133ee900/raw/index.html>
- python39Packages.geopandas: log was empty
- python39Packages.imgaug: log was empty
- python39Packages.osmnx: log was empty
- python39Packages.slicedimage: log was empty
- python39Packages.spectral-cube: log was empty

  2 packages failed to build and are new build failures:

- python37Packages.imgaug: plain log <https://termbin.com/52rs>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/5b5b9936a3f351f27e07e048c84a84c3/raw/index.html>
- python38Packages.imgaug: plain log <https://termbin.com/jysv>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/072c8b762d3a27b247ea11fadc821c90/raw/index.html>

205 packages built:

- apache-airflow (python37Packages.apache-airflow)
- aws-adfs (python38Packages.aws-adfs)
- aws-google-auth
- aws-mfa
- aws-sam-cli
- awscli
- awscli2
- awsebcli
- awslogs
- barman
- bash-my-aws
- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- buku
- certbot-full
- checkov
- cloud-custodian
- credstash (python38Packages.credstash)
- cura
- curaLulzbot
- deja-dup
- duplicity
- duply
- dvc-with-remotes
- elasticsearch-curator
- flatcam
- git-remote-codecommit
- home-assistant
- iceshelf
- ioquake3
- lexicon
- luigi
- mapproxy
- mumble
- mumble_overlay
- murmur
- nixops
- python37Packages.aiobotocore
- python37Packages.aplpy
- python37Packages.aws-adfs
- python37Packages.aws-sam-translator
- python37Packages.aws-xray-sdk
- python37Packages.basemap
- python37Packages.boto3
- python37Packages.botocore
- python37Packages.buildbot
- python37Packages.buildbot-full
- python37Packages.buildbot-ui
- python37Packages.cartopy
- python37Packages.celery
- python37Packages.certbot-dns-route53
- python37Packages.cfn-lint
- python37Packages.chalice
- python37Packages.credstash
- python37Packages.django-anymail
- python37Packages.django-raster
- python37Packages.djmail
- python37Packages.ec2instanceconnectcli
- python37Packages.fiona
- python37Packages.flask-admin
- python37Packages.flowlogs_reader
- python37Packages.fs-s3fs
- python37Packages.gensim
- python37Packages.geoalchemy2
- python37Packages.gradient
- python37Packages.hass-nabucasa
- python37Packages.kombu
- python37Packages.labelbox
- python37Packages.mapbox
- python37Packages.moto
- python37Packages.owslib
- python37Packages.pycognito
- python37Packages.pynamodb
- python37Packages.pyosmium
- python37Packages.pyproj
- python37Packages.rasterio
- python37Packages.s3fs
- python37Packages.s3transfer
- python37Packages.sapi-python-client
- python37Packages.scrapy
- python37Packages.scrapy-deltafetch
- python37Packages.scrapy-fake-useragent
- python37Packages.scrapy-splash
- python37Packages.serverlessrepo
- python37Packages.shapely
- python37Packages.slack-sdk
- python37Packages.slicedimage
- python37Packages.smart_open
- python37Packages.snowflake-connector-python
- python37Packages.snowflake-sqlalchemy
- python37Packages.spectral-cube
- python37Packages.tensorboardx
- python37Packages.uranium
- python37Packages.warrant
- python38Packages.aiobotocore
- python38Packages.aplpy
- python38Packages.aws-sam-translator
- python38Packages.aws-xray-sdk
- python38Packages.basemap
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
- python38Packages.flask-admin
- python38Packages.flowlogs_reader
- python38Packages.fs-s3fs
- python38Packages.gensim
- python38Packages.geoalchemy2
- python38Packages.gradient
- python38Packages.hass-nabucasa
- python38Packages.kombu
- python38Packages.labelbox
- python38Packages.mapbox
- python38Packages.moto
- python38Packages.owslib
- python38Packages.pycognito
- python38Packages.pynamodb
- python38Packages.pyosmium
- python38Packages.pyproj
- python38Packages.rasterio
- python38Packages.s3fs
- python38Packages.s3transfer
- python38Packages.sapi-python-client
- python38Packages.scrapy
- python38Packages.scrapy-deltafetch
- python38Packages.scrapy-fake-useragent
- python38Packages.scrapy-splash
- python38Packages.serverlessrepo
- python38Packages.shapely
- python38Packages.slack-sdk
- python38Packages.slicedimage
- python38Packages.smart_open
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python38Packages.spectral-cube
- python38Packages.tensorboardx
- python38Packages.uranium
- python38Packages.warrant
- python39Packages.aiobotocore
- python39Packages.aws-adfs
- python39Packages.aws-sam-translator
- python39Packages.aws-xray-sdk
- python39Packages.boto3
- python39Packages.botocore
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
- python39Packages.flask-admin
- python39Packages.flowlogs_reader
- python39Packages.fs-s3fs
- python39Packages.geoalchemy2
- python39Packages.hass-nabucasa
- python39Packages.kombu
- python39Packages.mapbox
- python39Packages.moto
- python39Packages.owslib
- python39Packages.pycognito
- python39Packages.pynamodb
- python39Packages.pyosmium
- python39Packages.pyproj
- python39Packages.rasterio
- python39Packages.s3fs
- python39Packages.s3transfer
- python39Packages.sapi-python-client
- python39Packages.scrapy
- python39Packages.scrapy-deltafetch
- python39Packages.scrapy-fake-useragent
- python39Packages.scrapy-splash
- python39Packages.serverlessrepo
- python39Packages.shapely
- python39Packages.slack-sdk
- python39Packages.uranium
- python39Packages.warrant
- quake3demo
- s3bro
- s4cmd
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

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

bash-my-aws:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '~/.bash-my-aws' doesn't match anything in file 'scripts/build-completions'
substituteStream(): WARNING: pattern '{HOME}' doesn't match anything in file 'bash_completion.sh'
```
Please check the offending substituteInPlace for typos or changes in source.

buku:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '@pytest.mark.slowtest' doesn't match anything in file 'tests/test_bukuDb.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python37Packages.flowlogs_reader:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.pynamodb:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.flowlogs_reader:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.pynamodb:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.flowlogs_reader:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.pynamodb:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.
