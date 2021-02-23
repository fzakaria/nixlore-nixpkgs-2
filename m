From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] remove unused inputs, remove stale substituteInPlace, other cleanups
Date: Tue, 23 Feb 2021 19:14:21 +0000
Message-ID: <114121.c784444953@nixpkgs.nixlore.dev>
In-Reply-To: <114121@nixpkgs.nixlore.dev>
References: <114121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114121#issuecomment-784444953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114121` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

8 packages marked as broken and skipped:

- flatcam
- mlflow-server
- python37Packages.flower
- python38Packages.flower
- python39Packages.flower
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.tensorboardx

  29 packages failed to build and already failed to build on hydra master:

- apache-airflow: plain log <https://termbin.com/9yxy>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/da898133b624d7e711bc4f3d10e72dec/raw/index.html>
- (python37Packages.apache-airflow): log was empty
- aws-adfs: log was empty
- (python38Packages.aws-adfs): log was empty
- aws-sam-cli: log was empty
- python37Packages.aws-adfs: log was empty
- python37Packages.descartes: plain log <https://termbin.com/ekn5>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/f90b167a29548f3a7bf76400ec7c0845/raw/index.html>
- python37Packages.geopandas: log was empty
- python37Packages.hass-nabucasa: log was empty
- python37Packages.labelbox: log was empty
- python37Packages.osmnx: log was empty
- python37Packages.tensorboardx: plain log <https://termbin.com/m6us>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/361b405caa3bfa6966557f5be58aa904/raw/index.html>
- python38Packages.descartes: plain log <https://termbin.com/60lq>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/eb6d28decdfe664a873ddceaa5d11bbd/raw/index.html>
- python38Packages.geopandas: log was empty
- python38Packages.hass-nabucasa: log was empty
- python38Packages.labelbox: log was empty
- python38Packages.osmnx: log was empty
- python38Packages.slack-sdk: plain log <https://termbin.com/d33m>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/a181bbbeabf14544f88ebf44d60ac424/raw/index.html>
- python38Packages.tensorboardx: plain log <https://termbin.com/iv4l>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/41eeb9fb9030ddfcfb56c63c672d0ae4/raw/index.html>
- python39Packages.aplpy: log was empty
- python39Packages.aws-adfs: log was empty
- python39Packages.basemap: plain log <https://termbin.com/2wdc>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/aef589d912f947b10639072c7a867660/raw/index.html>
- python39Packages.descartes: plain log <https://termbin.com/5w36>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/9306377f3838b857ea6c42d8c4261517/raw/index.html>
- python39Packages.geopandas: log was empty
- python39Packages.labelbox: log was empty
- python39Packages.osmnx: log was empty
- python39Packages.slack-sdk: plain log <https://termbin.com/gmw5>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/b14d304122a52243be7229f36092c819/raw/index.html>
- python39Packages.spectral-cube: log was empty
- streamlit: log was empty

178 packages built:

- aws-google-auth
- aws-mfa
- awscli
- awscli2
- awsebcli
- awslogs
- barman
- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- buku
- checkov
- cloud-custodian
- credstash (python38Packages.credstash)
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
- python37Packages.aiobotocore
- python37Packages.aplpy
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
- python37Packages.kombu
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
- python38Packages.kombu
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
- python38Packages.slicedimage
- python38Packages.smart_open
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python38Packages.spectral-cube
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
- python39Packages.gradient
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
- python39Packages.slicedimage
- python39Packages.warrant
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

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

buildbot-full:

Unused argument: `makeWrapperArgs`.
Near pkgs/development/interpreters/python/mk-python-derivation.nix:62:3:
```
   |
62 | , makeWrapperArgs ? []
   |   ^
```
Unused argument: `permitUserSite`.
Near pkgs/development/interpreters/python/mk-python-derivation.nix:73:3:
```
   |
73 | , permitUserSite ? false
   |   ^
```
buildbot-ui:

Unused argument: `makeWrapperArgs`.
Near pkgs/development/interpreters/python/mk-python-derivation.nix:62:3:
```
   |
62 | , makeWrapperArgs ? []
   |   ^
```
Unused argument: `permitUserSite`.
Near pkgs/development/interpreters/python/mk-python-derivation.nix:73:3:
```
   |
73 | , permitUserSite ? false
   |   ^
```
checkov:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

credstash:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/credstash/default.nix:13:5:
```
   |
13 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

duplicity:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/backup/duplicity/default.nix:37:5:
```
   |
37 |     ./linux-disable-timezone-test.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `fetchpatch`.
Near pkgs/tools/backup/duplicity/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
Unused argument: `backblaze-b2`.
Near pkgs/tools/backup/duplicity/default.nix:12:3:
```
   |
12 | , backblaze-b2
   |   ^
```
duply:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/backup/duply/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/backup/duply/default.nix:36:5:
```
   |
36 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

nixops:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nixops/default.nix:18:5:
```
   |
18 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nixops/default.nix:22:5:
```
   |
22 |     ./optional-virtd.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python37Packages.aws-sam-translator:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aws-sam-translator/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.aws-xray-sdk:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aws-xray-sdk/default.nix:28:3:
```
   |
28 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.basemap:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/basemap/default.nix:37:3:
```
   |
37 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/basemap/default.nix:45:5:
```
   |
45 |     license = with licenses; [ mit gpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python37Packages.boto3:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/boto3/default.nix:38:3:
```
   |
38 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.botocore:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/botocore/default.nix:40:3:
```
   |
40 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.buildbot-full:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package is missing a license

Near pkgs/development/python-modules/buildbot/default.nix:12:5:
```
   |
12 |     buildInputs = [ makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/buildbot/default.nix:12:5:
```
   |
12 |     buildInputs = [ makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Unused argument: `makeWrapperArgs`.
Near pkgs/development/interpreters/python/mk-python-derivation.nix:62:3:
```
   |
62 | , makeWrapperArgs ? []
   |   ^
```
Unused argument: `permitUserSite`.
Near pkgs/development/interpreters/python/mk-python-derivation.nix:73:3:
```
   |
73 | , permitUserSite ? false
   |   ^
```
python37Packages.buildbot-ui:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package is missing a license

Near pkgs/development/python-modules/buildbot/default.nix:12:5:
```
   |
12 |     buildInputs = [ makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/buildbot/default.nix:12:5:
```
   |
12 |     buildInputs = [ makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Unused argument: `makeWrapperArgs`.
Near pkgs/development/interpreters/python/mk-python-derivation.nix:62:3:
```
   |
62 | , makeWrapperArgs ? []
   |   ^
```
Unused argument: `permitUserSite`.
Near pkgs/development/interpreters/python/mk-python-derivation.nix:73:3:
```
   |
73 | , permitUserSite ? false
   |   ^
```
python37Packages.cartopy:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/cartopy/default.nix:54:5:
```
   |
54 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python37Packages.celery:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/celery/default.nix:37:3:
```
   |
37 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.cfn-lint:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/cfn-lint/default.nix:88:3:
```
   |
88 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.chalice:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.credstash:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/credstash/default.nix:33:3:
```
   |
33 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/credstash/default.nix:13:5:
```
   |
13 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python37Packages.descartes:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.django-raster:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-raster/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.djmail:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/djmail/default.nix:10:3:
```
   |
10 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.flowlogs_reader:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.fs-s3fs:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.gensim:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/gensim/default.nix:40:5:
```
   |
40 |     license = lib.licenses.lgpl21;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python37Packages.geoalchemy2:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/geoalchemy2/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Unused argument: `pytest`.
Near pkgs/development/python-modules/geoalchemy2/default.nix:7:3:
```
  |
7 | , pytest
  |   ^
```
python37Packages.geopandas:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.gradient:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.hass-nabucasa:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/hass-nabucasa/default.nix:52:5:
```
   |
52 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python37Packages.kombu:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/kombu/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.moto:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/moto/default.nix:263:5:
```
    |
263 |     maintainers = [ ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.7-boto3-1.17.12

Near pkgs/development/python-modules/moto/default.nix:82:3:
```
   |
82 |   checkInputs = [ boto3 nose freezegun pytestCheckHook sure parameterized ];
   |   ^
```
Near pkgs/development/python-modules/moto/default.nix:59:3:
```
   |
59 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python37Packages.owslib:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/owslib/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.pycognito:

Unused argument: `cryptography`.
Near pkgs/development/python-modules/pycognito/default.nix:4:3:
```
  |
4 | , cryptography
  |   ^
```
python37Packages.pynamodb:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pynamodb/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.pyproj:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyproj/default.nix:55:3:
```
   |
55 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Unused argument: `python`.
Near pkgs/development/python-modules/pyproj/default.nix:1:45:
```
  |
1 | { lib, buildPythonPackage, fetchFromGitHub, python, pkgs, pythonOlder, isPy27, substituteAll
  |                                             ^
```
python37Packages.rasterio:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.s3fs:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.s3transfer:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/s3transfer/default.nix:46:3:
```
   |
46 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.sapi-python-client:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.scrapy-fake-useragent:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/scrapy-fake-useragent/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.shapely:

Package is missing a license

Near pkgs/development/python-modules/shapely/default.nix:49:3:
```
   |
49 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

python37Packages.smart_open:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.snowflake-connector-python:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-connector-python/default.nix:68:3:
```
   |
68 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.snowflake-sqlalchemy:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-sqlalchemy/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python37Packages.warrant:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.aws-sam-translator:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aws-sam-translator/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.aws-xray-sdk:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aws-xray-sdk/default.nix:28:3:
```
   |
28 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.basemap:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/basemap/default.nix:37:3:
```
   |
37 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/basemap/default.nix:45:5:
```
   |
45 |     license = with licenses; [ mit gpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.boto3:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/boto3/default.nix:38:3:
```
   |
38 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.botocore:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/botocore/default.nix:40:3:
```
   |
40 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.cartopy:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/cartopy/default.nix:54:5:
```
   |
54 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.celery:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/celery/default.nix:37:3:
```
   |
37 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.cfn-lint:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/cfn-lint/default.nix:88:3:
```
   |
88 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.chalice:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.descartes:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.django-raster:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-raster/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.djmail:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/djmail/default.nix:10:3:
```
   |
10 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.flowlogs_reader:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.fs-s3fs:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.gensim:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/gensim/default.nix:40:5:
```
   |
40 |     license = lib.licenses.lgpl21;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.geoalchemy2:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/geoalchemy2/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Unused argument: `pytest`.
Near pkgs/development/python-modules/geoalchemy2/default.nix:7:3:
```
  |
7 | , pytest
  |   ^
```
python38Packages.geopandas:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.gradient:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.hass-nabucasa:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/hass-nabucasa/default.nix:52:5:
```
   |
52 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python38Packages.kombu:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/kombu/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.moto:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/moto/default.nix:263:5:
```
    |
263 |     maintainers = [ ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-boto3-1.17.12

Near pkgs/development/python-modules/moto/default.nix:82:3:
```
   |
82 |   checkInputs = [ boto3 nose freezegun pytestCheckHook sure parameterized ];
   |   ^
```
Near pkgs/development/python-modules/moto/default.nix:59:3:
```
   |
59 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python38Packages.owslib:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/owslib/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.pycognito:

Unused argument: `cryptography`.
Near pkgs/development/python-modules/pycognito/default.nix:4:3:
```
  |
4 | , cryptography
  |   ^
```
python38Packages.pynamodb:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pynamodb/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.pyproj:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyproj/default.nix:55:3:
```
   |
55 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Unused argument: `python`.
Near pkgs/development/python-modules/pyproj/default.nix:1:45:
```
  |
1 | { lib, buildPythonPackage, fetchFromGitHub, python, pkgs, pythonOlder, isPy27, substituteAll
  |                                             ^
```
python38Packages.rasterio:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.s3fs:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.s3transfer:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/s3transfer/default.nix:46:3:
```
   |
46 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.sapi-python-client:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.scrapy-fake-useragent:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/scrapy-fake-useragent/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.shapely:

Package is missing a license

Near pkgs/development/python-modules/shapely/default.nix:49:3:
```
   |
49 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

python38Packages.smart_open:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.snowflake-connector-python:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-connector-python/default.nix:68:3:
```
   |
68 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.snowflake-sqlalchemy:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-sqlalchemy/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.warrant:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.aws-sam-translator:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aws-sam-translator/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.aws-xray-sdk:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aws-xray-sdk/default.nix:28:3:
```
   |
28 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.basemap:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/basemap/default.nix:37:3:
```
   |
37 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/basemap/default.nix:45:5:
```
   |
45 |     license = with licenses; [ mit gpl2 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python39Packages.boto3:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/boto3/default.nix:38:3:
```
   |
38 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.botocore:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/botocore/default.nix:40:3:
```
   |
40 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.cartopy:

`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/cartopy/default.nix:54:5:
```
   |
54 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python39Packages.celery:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/celery/default.nix:37:3:
```
   |
37 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.cfn-lint:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/cfn-lint/default.nix:88:3:
```
   |
88 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.chalice:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.credstash:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/credstash/default.nix:33:3:
```
   |
33 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/credstash/default.nix:13:5:
```
   |
13 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python39Packages.descartes:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.django-raster:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-raster/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.djmail:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/djmail/default.nix:10:3:
```
   |
10 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.flowlogs_reader:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.fs-s3fs:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.geoalchemy2:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/geoalchemy2/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Unused argument: `pytest`.
Near pkgs/development/python-modules/geoalchemy2/default.nix:7:3:
```
  |
7 | , pytest
  |   ^
```
python39Packages.geopandas:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.gradient:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.hass-nabucasa:

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/hass-nabucasa/default.nix:52:5:
```
   |
52 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

python39Packages.kombu:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/kombu/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.moto:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/moto/default.nix:263:5:
```
    |
263 |     maintainers = [ ];
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-boto3-1.17.12

Near pkgs/development/python-modules/moto/default.nix:82:3:
```
   |
82 |   checkInputs = [ boto3 nose freezegun pytestCheckHook sure parameterized ];
   |   ^
```
Near pkgs/development/python-modules/moto/default.nix:59:3:
```
   |
59 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

python39Packages.owslib:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/owslib/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.pycognito:

Unused argument: `cryptography`.
Near pkgs/development/python-modules/pycognito/default.nix:4:3:
```
  |
4 | , cryptography
  |   ^
```
python39Packages.pynamodb:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pynamodb/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.pyproj:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyproj/default.nix:55:3:
```
   |
55 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Unused argument: `python`.
Near pkgs/development/python-modules/pyproj/default.nix:1:45:
```
  |
1 | { lib, buildPythonPackage, fetchFromGitHub, python, pkgs, pythonOlder, isPy27, substituteAll
  |                                             ^
```
python39Packages.rasterio:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.s3fs:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.s3transfer:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/s3transfer/default.nix:46:3:
```
   |
46 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.sapi-python-client:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.scrapy-fake-useragent:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/scrapy-fake-useragent/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.shapely:

Package is missing a license

Near pkgs/development/python-modules/shapely/default.nix:49:3:
```
   |
49 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md

python39Packages.warrant:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

s3bro:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

ssm-session-manager-plugin:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix:29:3:
```
   |
29 |   installPhase = "install -m755 -D ${archivePath}/bin/session-manager-plugin $out/bin/session-manager-plugin";
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
