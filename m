From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aws-cli: 1.19.5 -> 1.19.12
Date: Mon, 22 Feb 2021 07:44:19 +0000
Message-ID: <113954.c783163761@nixpkgs.nixlore.dev>
In-Reply-To: <113954@nixpkgs.nixlore.dev>
References: <113954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113954#issuecomment-783163761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113954` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- mlflow-server
- python37Packages.flower
- python38Packages.flower
- python39Packages.flower
- python39Packages.tensorboardx

  16 packages failed to build and already failed to build on hydra master:

- mapproxy: log was empty
- python37Packages.cartopy: log was empty
- python37Packages.geopandas: log was empty
- python37Packages.labelbox: log was empty
- python37Packages.osmnx: log was empty
- python37Packages.tiros: plain log <https://termbin.com/i5t6>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/7c7c2aa430b6603aa76869e7cdb6a1fe/raw/index.html>
- python38Packages.cartopy: log was empty
- python38Packages.geopandas: log was empty
- python38Packages.labelbox: log was empty
- python38Packages.osmnx: log was empty
- python38Packages.tiros: plain log <https://termbin.com/6wrh>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/b70ad02b9f92480904deee32c63ce898/raw/index.html>
- python39Packages.cartopy: log was empty
- python39Packages.geopandas: log was empty
- python39Packages.osmnx: log was empty
- python39Packages.slicedimage: log was empty
- python39Packages.tiros: plain log <https://termbin.com/dcsu>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/2ee40f0c241f59f61bc13d1ee1507d7f/raw/index.html>

161 packages built:

- aws-adfs (python38Packages.aws-adfs)
- aws-google-auth
- aws-mfa
- aws-sam-cli
- awscli
- awsebcli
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
- nixops
- python37Packages.aiobotocore
- python37Packages.aws-adfs
- python37Packages.aws-sam-translator
- python37Packages.aws-xray-sdk
- python37Packages.boto3
- python37Packages.botocore
- python37Packages.buildbot
- python37Packages.buildbot-full
- python37Packages.buildbot-ui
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
- python37Packages.flowlogs_reader
- python37Packages.fs-s3fs
- python37Packages.gensim
- python37Packages.gradient
- python37Packages.hass-nabucasa
- python37Packages.kombu
- python37Packages.mapbox
- python37Packages.moto
- python37Packages.pycognito
- python37Packages.pynamodb
- python37Packages.rasterio
- python37Packages.s3fs
- python37Packages.s3transfer
- python37Packages.sapi-python-client
- python37Packages.scrapy
- python37Packages.scrapy-deltafetch
- python37Packages.scrapy-fake-useragent
- python37Packages.scrapy-splash
- python37Packages.serverlessrepo
- python37Packages.slack-sdk
- python37Packages.slicedimage
- python37Packages.smart_open
- python37Packages.snowflake-connector-python
- python37Packages.snowflake-sqlalchemy
- python37Packages.tensorboardx
- python37Packages.warrant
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
- python38Packages.gensim
- python38Packages.gradient
- python38Packages.hass-nabucasa
- python38Packages.kombu
- python38Packages.mapbox
- python38Packages.moto
- python38Packages.pycognito
- python38Packages.pynamodb
- python38Packages.rasterio
- python38Packages.s3fs
- python38Packages.s3transfer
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
- python39Packages.hass-nabucasa
- python39Packages.kombu
- python39Packages.mapbox
- python39Packages.moto
- python39Packages.pycognito
- python39Packages.pynamodb
- python39Packages.rasterio
- python39Packages.s3fs
- python39Packages.s3transfer
- python39Packages.sapi-python-client
- python39Packages.scrapy
- python39Packages.scrapy-deltafetch
- python39Packages.scrapy-fake-useragent
- python39Packages.scrapy-splash
- python39Packages.serverlessrepo
- python39Packages.slack-sdk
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
- streamlit

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

awscli:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'PyYAML>=3.10,<5.4' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

aws-mfa:

Unused argument: `pkgs`.
Near pkgs/tools/admin/aws-mfa/default.nix:4:3:
```
  |
4 | , pkgs
  |   ^
```
bash-my-aws:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '~/.bash-my-aws' doesn't match anything in file 'scripts/build-completions'
substituteStream(): WARNING: pattern '{HOME}' doesn't match anything in file 'bash_completion.sh'
```
Please check the offending substituteInPlace for typos or changes in source.

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/tools/admin/bash-my-aws/default.nix:29:3:
```
   |
29 |   checkPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/admin/bash-my-aws/default.nix:35:3:
```
   |
35 |   installPhase=''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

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
certbot-full:

Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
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

deja-dup:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/backup/deja-dup/default.nix:35:5:
```
   |
35 |     (substituteAll {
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

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/backup/duply/default.nix:36:5:
```
   |
36 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/backup/duply/default.nix:14:3:
```
   |
14 |   buildInputs = [ txt2man makeWrapper ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/backup/duply/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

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

python37Packages.aiobotocore:

Unused argument: `pytestrunner`.
Near pkgs/development/python-modules/aiobotocore/default.nix:6:3:
```
  |
6 | , pytestrunner
  |   ^
```
Unused argument: `typing-extensions`.
Near pkgs/development/python-modules/aiobotocore/default.nix:7:3:
```
  |
7 | , typing-extensions
  |   ^
```
python37Packages.aws-sam-translator:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aws-sam-translator/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.aws-xray-sdk:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aws-xray-sdk/default.nix:28:3:
```
   |
28 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.boto3:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/boto3/default.nix:38:3:
```
   |
38 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.botocore:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'docutils>=0.10,<0.16' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/botocore/default.nix:44:3:
```
   |
44 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.buildbot-full:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/buildbot/default.nix:12:5:
```
   |
12 |     buildInputs = [ makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/development/python-modules/buildbot/default.nix:12:5:
```
   |
12 |     buildInputs = [ makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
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
python37Packages.buildbot:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/default.nix:101:7:
```
    |
101 |       license = licenses.gpl2;
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.buildbot-ui:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/buildbot/default.nix:12:5:
```
   |
12 |     buildInputs = [ makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/development/python-modules/buildbot/default.nix:12:5:
```
   |
12 |     buildInputs = [ makeWrapper ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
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

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'attrs>=19.3.0,<20.3.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.credstash:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/credstash/default.nix:33:3:
```
   |
33 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/credstash/default.nix:13:5:
```
   |
13 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python37Packages.django-raster:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-raster/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.djmail:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/djmail/default.nix:10:3:
```
   |
10 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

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

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/gensim/default.nix:40:5:
```
   |
40 |     license = lib.licenses.lgpl21;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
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

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'amqp==2.5.1' doesn't match anything in file 'requirements/default.txt'
```
Please check the offending substituteInPlace for typos or changes in source.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/kombu/default.nix:41:3:
```
   |
41 |   meta = with lib; {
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

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pynamodb/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.rasterio:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.s3fs:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.s3transfer:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/s3transfer/default.nix:46:3:
```
   |
46 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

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

python37Packages.serverlessrepo:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'pyyaml~=3.12' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python37Packages.smart_open:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'moto==0.4.31' doesn't match anything in file './setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.snowflake-connector-python:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''boto3>=1.4.4,<1.16',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''cryptography>=2.5.0,<3.0.0',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''idna<2.10',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''requests<2.24.0',' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-connector-python/default.nix:72:3:
```
   |
72 |   meta = with lib; {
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

python37Packages.tiros:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/tiros/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/development/python-modules/tiros/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python37Packages.warrant:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.aiobotocore:

Unused argument: `pytestrunner`.
Near pkgs/development/python-modules/aiobotocore/default.nix:6:3:
```
  |
6 | , pytestrunner
  |   ^
```
Unused argument: `typing-extensions`.
Near pkgs/development/python-modules/aiobotocore/default.nix:7:3:
```
  |
7 | , typing-extensions
  |   ^
```
python38Packages.aws-sam-translator:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aws-sam-translator/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.aws-xray-sdk:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aws-xray-sdk/default.nix:28:3:
```
   |
28 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.boto3:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/boto3/default.nix:38:3:
```
   |
38 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.botocore:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'docutils>=0.10,<0.16' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/botocore/default.nix:44:3:
```
   |
44 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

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

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'attrs>=19.3.0,<20.3.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.django-raster:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-raster/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.djmail:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/djmail/default.nix:10:3:
```
   |
10 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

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

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/gensim/default.nix:40:5:
```
   |
40 |     license = lib.licenses.lgpl21;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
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

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'amqp==2.5.1' doesn't match anything in file 'requirements/default.txt'
```
Please check the offending substituteInPlace for typos or changes in source.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/kombu/default.nix:41:3:
```
   |
41 |   meta = with lib; {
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

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pynamodb/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.rasterio:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.s3fs:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.s3transfer:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/s3transfer/default.nix:46:3:
```
   |
46 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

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

python38Packages.serverlessrepo:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'pyyaml~=3.12' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python38Packages.smart_open:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'moto==0.4.31' doesn't match anything in file './setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.snowflake-connector-python:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''boto3>=1.4.4,<1.16',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''cryptography>=2.5.0,<3.0.0',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''idna<2.10',' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern ''requests<2.24.0',' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/snowflake-connector-python/default.nix:72:3:
```
   |
72 |   meta = with lib; {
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

python38Packages.tiros:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/tiros/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/development/python-modules/tiros/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.warrant:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.aiobotocore:

Unused argument: `pytestrunner`.
Near pkgs/development/python-modules/aiobotocore/default.nix:6:3:
```
  |
6 | , pytestrunner
  |   ^
```
Unused argument: `typing-extensions`.
Near pkgs/development/python-modules/aiobotocore/default.nix:7:3:
```
  |
7 | , typing-extensions
  |   ^
```
python39Packages.aws-sam-translator:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aws-sam-translator/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.aws-xray-sdk:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aws-xray-sdk/default.nix:28:3:
```
   |
28 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.boto3:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/boto3/default.nix:38:3:
```
   |
38 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.botocore:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'docutils>=0.10,<0.16' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/botocore/default.nix:44:3:
```
   |
44 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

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

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'attrs>=19.3.0,<20.3.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.credstash:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/credstash/default.nix:33:3:
```
   |
33 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/credstash/default.nix:13:5:
```
   |
13 |     (fetchpatch {
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

python39Packages.django-raster:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-raster/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.djmail:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/djmail/default.nix:10:3:
```
   |
10 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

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

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'amqp==2.5.1' doesn't match anything in file 'requirements/default.txt'
```
Please check the offending substituteInPlace for typos or changes in source.

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/kombu/default.nix:41:3:
```
   |
41 |   meta = with lib; {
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

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pynamodb/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.rasterio:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.s3fs:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.s3transfer:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/s3transfer/default.nix:46:3:
```
   |
46 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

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

python39Packages.serverlessrepo:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'pyyaml~=3.12' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python39Packages.tiros:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/tiros/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/development/python-modules/tiros/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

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
