From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.msrest: 0.6.21 -> 0.7.1 Fixes build issue with azure-mgmt-subscription
Date: Sat, 01 Oct 2022 15:48:22 +0000
Message-ID: <193926.c1264402778@nixpkgs.nixlore.dev>
In-Reply-To: <193926@nixpkgs.nixlore.dev>
References: <193926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193926#issuecomment-1264402778
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 193926` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- pgadmin
- python310Packages.sapi-python-client
- python39Packages.sapi-python-client

  26 packages failed to build and already failed to build on hydra master:

- dvc: plain log <https://termbin.com/lz8b>
- dvc-with-remotes: log was empty
- openai: log was empty
- python310Packages.dalle-mini: log was empty
- python310Packages.spacy: log was empty
- python310Packages.spacy-loggers: log was empty
- python310Packages.spacy-transformers: log was empty
- python310Packages.textacy: log was empty
- python310Packages.wandb: plain log <https://termbin.com/qhov>
- python39Packages.dalle-mini: log was empty
- python39Packages.openai: log was empty
- python39Packages.spacy: log was empty
- python39Packages.spacy-loggers: log was empty
- python39Packages.spacy-transformers: log was empty
- python39Packages.textacy: log was empty
- python39Packages.wandb: plain log <https://termbin.com/6c3e>
- sourcehut.buildsrht: plain log <https://termbin.com/70yi>
- sourcehut.dispatchsrht: plain log <https://termbin.com/gzcv>
- sourcehut.gitsrht: log was empty
- sourcehut.hgsrht: log was empty
- sourcehut.hubsrht: plain log <https://termbin.com/fmf9>
- sourcehut.listssrht: plain log <https://termbin.com/yfct>
- sourcehut.mansrht: plain log <https://termbin.com/j03n>
- sourcehut.metasrht: plain log <https://termbin.com/gdbu>
- sourcehut.pastesrht: plain log <https://termbin.com/3ies>
- sourcehut.todosrht: plain log <https://termbin.com/rc18>

  2 packages failed to build and are new build failures:

- dbx: plain log <https://termbin.com/c18s>
- (python310Packages.openai): log was empty

262 packages built:

- appdaemon
- azure-cli
- barman
- baserow
- home-assistant-component-tests.azure_event_hub
- parsedmarc (python310Packages.parsedmarc)
- pgadmin4
- python310Packages.adlfs
- python310Packages.azure-appconfiguration
- python310Packages.azure-applicationinsights
- python310Packages.azure-batch
- python310Packages.azure-containerregistry
- python310Packages.azure-core
- python310Packages.azure-data-tables
- python310Packages.azure-eventgrid
- python310Packages.azure-eventhub
- python310Packages.azure-functions-devops-build
- python310Packages.azure-graphrbac
- python310Packages.azure-identity
- python310Packages.azure-keyvault
- python310Packages.azure-keyvault-administration
- python310Packages.azure-keyvault-certificates
- python310Packages.azure-keyvault-keys
- python310Packages.azure-keyvault-secrets
- python310Packages.azure-loganalytics
- python310Packages.azure-mgmt-advisor
- python310Packages.azure-mgmt-apimanagement
- python310Packages.azure-mgmt-appconfiguration
- python310Packages.azure-mgmt-applicationinsights
- python310Packages.azure-mgmt-authorization
- python310Packages.azure-mgmt-batch
- python310Packages.azure-mgmt-batchai
- python310Packages.azure-mgmt-billing
- python310Packages.azure-mgmt-botservice
- python310Packages.azure-mgmt-cdn
- python310Packages.azure-mgmt-cognitiveservices
- python310Packages.azure-mgmt-commerce
- python310Packages.azure-mgmt-common
- python310Packages.azure-mgmt-compute
- python310Packages.azure-mgmt-consumption
- python310Packages.azure-mgmt-containerinstance
- python310Packages.azure-mgmt-containerregistry
- python310Packages.azure-mgmt-containerservice
- python310Packages.azure-mgmt-core
- python310Packages.azure-mgmt-cosmosdb
- python310Packages.azure-mgmt-databoxedge
- python310Packages.azure-mgmt-datafactory
- python310Packages.azure-mgmt-datalake-analytics
- python310Packages.azure-mgmt-datalake-store
- python310Packages.azure-mgmt-datamigration
- python310Packages.azure-mgmt-deploymentmanager
- python310Packages.azure-mgmt-devspaces
- python310Packages.azure-mgmt-devtestlabs
- python310Packages.azure-mgmt-dns
- python310Packages.azure-mgmt-eventgrid
- python310Packages.azure-mgmt-eventhub
- python310Packages.azure-mgmt-extendedlocation
- python310Packages.azure-mgmt-hanaonazure
- python310Packages.azure-mgmt-hdinsight
- python310Packages.azure-mgmt-imagebuilder
- python310Packages.azure-mgmt-iotcentral
- python310Packages.azure-mgmt-iothub
- python310Packages.azure-mgmt-iothubprovisioningservices
- python310Packages.azure-mgmt-keyvault
- python310Packages.azure-mgmt-kusto
- python310Packages.azure-mgmt-loganalytics
- python310Packages.azure-mgmt-logic
- python310Packages.azure-mgmt-machinelearningcompute
- python310Packages.azure-mgmt-managedservices
- python310Packages.azure-mgmt-managementgroups
- python310Packages.azure-mgmt-managementpartner
- python310Packages.azure-mgmt-maps
- python310Packages.azure-mgmt-marketplaceordering
- python310Packages.azure-mgmt-media
- python310Packages.azure-mgmt-monitor
- python310Packages.azure-mgmt-msi
- python310Packages.azure-mgmt-netapp
- python310Packages.azure-mgmt-network
- python310Packages.azure-mgmt-notificationhubs
- python310Packages.azure-mgmt-policyinsights
- python310Packages.azure-mgmt-powerbiembedded
- python310Packages.azure-mgmt-privatedns
- python310Packages.azure-mgmt-rdbms
- python310Packages.azure-mgmt-recoveryservices
- python310Packages.azure-mgmt-recoveryservicesbackup
- python310Packages.azure-mgmt-redhatopenshift
- python310Packages.azure-mgmt-redis
- python310Packages.azure-mgmt-relay
- python310Packages.azure-mgmt-reservations
- python310Packages.azure-mgmt-resource
- python310Packages.azure-mgmt-scheduler
- python310Packages.azure-mgmt-search
- python310Packages.azure-mgmt-security
- python310Packages.azure-mgmt-servicebus
- python310Packages.azure-mgmt-servicefabric
- python310Packages.azure-mgmt-servicefabricmanagedclusters
- python310Packages.azure-mgmt-servicelinker
- python310Packages.azure-mgmt-signalr
- python310Packages.azure-mgmt-sql
- python310Packages.azure-mgmt-sqlvirtualmachine
- python310Packages.azure-mgmt-storage
- python310Packages.azure-mgmt-subscription
- python310Packages.azure-mgmt-synapse
- python310Packages.azure-mgmt-trafficmanager
- python310Packages.azure-mgmt-web
- python310Packages.azure-multiapi-storage
- python310Packages.azure-servicebus
- python310Packages.azure-servicefabric
- python310Packages.azure-storage-blob
- python310Packages.azure-storage-file-share
- python310Packages.azure-synapse-accesscontrol
- python310Packages.azure-synapse-artifacts
- python310Packages.azure-synapse-managedprivateendpoints
- python310Packages.azure-synapse-spark
- python310Packages.celery
- python310Packages.celery-redbeat
- python310Packages.django-celery-beat
- python310Packages.django-celery-email
- python310Packages.django-health-check
- python310Packages.django-raster
- python310Packages.django-storages
- python310Packages.djmail
- python310Packages.dvc-task
- python310Packages.flower
- python310Packages.gensim
- python310Packages.kbcstorage
- python310Packages.kombu
- python310Packages.msrest
- python310Packages.msrestazure
- python310Packages.pathy
- python310Packages.smart-open
- python310Packages.vsts
- python310Packages.vsts-cd-manager
- python39Packages.adlfs
- python39Packages.azure-appconfiguration
- python39Packages.azure-applicationinsights
- python39Packages.azure-batch
- python39Packages.azure-containerregistry
- python39Packages.azure-core
- python39Packages.azure-data-tables
- python39Packages.azure-eventgrid
- python39Packages.azure-eventhub
- python39Packages.azure-functions-devops-build
- python39Packages.azure-graphrbac
- python39Packages.azure-identity
- python39Packages.azure-keyvault
- python39Packages.azure-keyvault-administration
- python39Packages.azure-keyvault-certificates
- python39Packages.azure-keyvault-keys
- python39Packages.azure-keyvault-secrets
- python39Packages.azure-loganalytics
- python39Packages.azure-mgmt-advisor
- python39Packages.azure-mgmt-apimanagement
- python39Packages.azure-mgmt-appconfiguration
- python39Packages.azure-mgmt-applicationinsights
- python39Packages.azure-mgmt-authorization
- python39Packages.azure-mgmt-batch
- python39Packages.azure-mgmt-batchai
- python39Packages.azure-mgmt-billing
- python39Packages.azure-mgmt-botservice
- python39Packages.azure-mgmt-cdn
- python39Packages.azure-mgmt-cognitiveservices
- python39Packages.azure-mgmt-commerce
- python39Packages.azure-mgmt-common
- python39Packages.azure-mgmt-compute
- python39Packages.azure-mgmt-consumption
- python39Packages.azure-mgmt-containerinstance
- python39Packages.azure-mgmt-containerregistry
- python39Packages.azure-mgmt-containerservice
- python39Packages.azure-mgmt-core
- python39Packages.azure-mgmt-cosmosdb
- python39Packages.azure-mgmt-databoxedge
- python39Packages.azure-mgmt-datafactory
- python39Packages.azure-mgmt-datalake-analytics
- python39Packages.azure-mgmt-datalake-store
- python39Packages.azure-mgmt-datamigration
- python39Packages.azure-mgmt-deploymentmanager
- python39Packages.azure-mgmt-devspaces
- python39Packages.azure-mgmt-devtestlabs
- python39Packages.azure-mgmt-dns
- python39Packages.azure-mgmt-eventgrid
- python39Packages.azure-mgmt-eventhub
- python39Packages.azure-mgmt-extendedlocation
- python39Packages.azure-mgmt-hanaonazure
- python39Packages.azure-mgmt-hdinsight
- python39Packages.azure-mgmt-imagebuilder
- python39Packages.azure-mgmt-iotcentral
- python39Packages.azure-mgmt-iothub
- python39Packages.azure-mgmt-iothubprovisioningservices
- python39Packages.azure-mgmt-keyvault
- python39Packages.azure-mgmt-kusto
- python39Packages.azure-mgmt-loganalytics
- python39Packages.azure-mgmt-logic
- python39Packages.azure-mgmt-machinelearningcompute
- python39Packages.azure-mgmt-managedservices
- python39Packages.azure-mgmt-managementgroups
- python39Packages.azure-mgmt-managementpartner
- python39Packages.azure-mgmt-maps
- python39Packages.azure-mgmt-marketplaceordering
- python39Packages.azure-mgmt-media
- python39Packages.azure-mgmt-monitor
- python39Packages.azure-mgmt-msi
- python39Packages.azure-mgmt-netapp
- python39Packages.azure-mgmt-network
- python39Packages.azure-mgmt-notificationhubs
- python39Packages.azure-mgmt-policyinsights
- python39Packages.azure-mgmt-powerbiembedded
- python39Packages.azure-mgmt-privatedns
- python39Packages.azure-mgmt-rdbms
- python39Packages.azure-mgmt-recoveryservices
- python39Packages.azure-mgmt-recoveryservicesbackup
- python39Packages.azure-mgmt-redhatopenshift
- python39Packages.azure-mgmt-redis
- python39Packages.azure-mgmt-relay
- python39Packages.azure-mgmt-reservations
- python39Packages.azure-mgmt-resource
- python39Packages.azure-mgmt-scheduler
- python39Packages.azure-mgmt-search
- python39Packages.azure-mgmt-security
- python39Packages.azure-mgmt-servicebus
- python39Packages.azure-mgmt-servicefabric
- python39Packages.azure-mgmt-servicefabricmanagedclusters
- python39Packages.azure-mgmt-servicelinker
- python39Packages.azure-mgmt-signalr
- python39Packages.azure-mgmt-sql
- python39Packages.azure-mgmt-sqlvirtualmachine
- python39Packages.azure-mgmt-storage
- python39Packages.azure-mgmt-subscription
- python39Packages.azure-mgmt-synapse
- python39Packages.azure-mgmt-trafficmanager
- python39Packages.azure-mgmt-web
- python39Packages.azure-multiapi-storage
- python39Packages.azure-servicebus
- python39Packages.azure-servicefabric
- python39Packages.azure-storage-blob
- python39Packages.azure-storage-file-share
- python39Packages.azure-synapse-accesscontrol
- python39Packages.azure-synapse-artifacts
- python39Packages.azure-synapse-managedprivateendpoints
- python39Packages.azure-synapse-spark
- python39Packages.celery
- python39Packages.celery-redbeat
- python39Packages.django-celery-beat
- python39Packages.django-celery-email
- python39Packages.django-health-check
- python39Packages.django-raster
- python39Packages.django-storages
- python39Packages.djmail
- python39Packages.dvc-task
- python39Packages.flower
- python39Packages.gensim
- python39Packages.kbcstorage
- python39Packages.kombu
- python39Packages.msrest
- python39Packages.msrestazure
- python39Packages.parsedmarc
- python39Packages.pathy
- python39Packages.smart-open
- python39Packages.vsts
- python39Packages.vsts-cd-manager
- snakemake
- sourcehut.coresrht

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

baserow:

got build log for '/nix/store/7is5i9y8asfvyphp1888f96d0h5n9zzk-python3.10-baserow-1.10.2' from 'daemon'
When evaluating attribute ‘baserow’:
warning: duplicate-check-inputs
Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.10-boto3-1.24.75

Near pkgs/servers/baserow/default.nix:94:3:
```
   |
94 |   checkInputs = [
   |   ^
```
Near pkgs/servers/baserow/default.nix:51:3:
```
   |
51 |   propagatedBuildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md

dvc:

error: build log of '/nix/store/67z0yzw5hnw3s77ag54wzvhrx6c829ys-dvc-2.17.0' is not available
When evaluating attribute ‘dvc’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/applications/version-management/dvc/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
dvc-with-remotes:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/applications/version-management/dvc/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
home-assistant-component-tests.azure_event_hub:

got build log for '/nix/store/c06qjymmiywn3fafnyhi55l8mcd5vv7v-homeassistant-test-azure_event_hub-2022.9.7' from 'daemon'
When evaluating attribute ‘home-assistant-component-tests.azure_event_hub’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/servers/home-assistant/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
parsedmarc:

got build log for '/nix/store/7r3fycdiaz32gj7zmypwl63kpvphjgvq-python3.10-parsedmarc-8.2.0' from 'daemon'
When evaluating attribute ‘parsedmarc’:
warning: unused-argument
Unused argument: `python`.
Near pkgs/development/python-modules/parsedmarc/default.nix:6:3:
```
  |
6 | , python
  |   ^
```
python310Packages.azure-appconfiguration:

got build log for '/nix/store/ikbafz606da19552yqdwhn60jfcdb1w2-python3.10-azure-appconfiguration-1.3.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-appconfiguration’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-appconfiguration/default.nix:23:
```
   |
23 |     description = "Microsoft App Configuration Data Library for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python310Packages.azure-applicationinsights:

got build log for '/nix/store/3f0m4xrny73dwsxn5646ws4yblshsfld-python3.10-azure-applicationinsights-0.1.1' from 'daemon'
When evaluating attribute ‘python310Packages.azure-applicationinsights’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-applicationinsights/default.nix:27:
```
   |
27 |     description = "This is the Microsoft Azure Application Insights Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-functions-devops-build:

got build log for '/nix/store/jmdi1sn82sgh8085ip6fyav56lwpxixd-python3.10-azure-functions-devops-build-0.0.22' from 'daemon'
When evaluating attribute ‘python310Packages.azure-functions-devops-build’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-functions-devops-build/default.nix:25:
```
   |
25 |     description = "Integrate Azure Functions with Azure DevOps. Specifically made for the Azure CLI";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-graphrbac:

got build log for '/nix/store/nvvxc4hcm74y11m6nbg778g7xdzhydvn-python3.10-azure-graphrbac-0.61.1' from 'daemon'
When evaluating attribute ‘python310Packages.azure-graphrbac’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-graphrbac/default.nix:29:
```
   |
29 |     description = "This is the Microsoft Azure Graph RBAC Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-keyvault-secrets:

got build log for '/nix/store/ykz3nxvsnm0cpmdf8smzxk86bnfjf96s-python3.10-azure-keyvault-secrets-4.6.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-keyvault-secrets’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-keyvault-secrets/default.nix:37:
```
   |
37 |     description = "Microsoft Azure Key Vault Secrets Client Library for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-loganalytics:

got build log for '/nix/store/96b0y0c9v9qy7sqpf2cn7h6mpd773lxd-python3.10-azure-loganalytics-0.1.1' from 'daemon'
When evaluating attribute ‘python310Packages.azure-loganalytics’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-loganalytics/default.nix:29:
```
   |
29 |     description = "This is the Microsoft Azure Log Analytics Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-advisor:

got build log for '/nix/store/gk8gjfkb7y5phsilf89zibvdkvin2aj3-python3.10-azure-mgmt-advisor-9.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-advisor’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-advisor/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Advisor Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-applicationinsights:

got build log for '/nix/store/inl2w9wji78f6bqlr718nnk9y852kl4j-python3.10-azure-mgmt-applicationinsights-3.1.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-applicationinsights’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-applicationinsights/default.nix:37:
```
   |
37 |     description = "This is the Microsoft Azure Application Insights Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-authorization:

got build log for '/nix/store/kg7rryxl1f7y5jkywb6m5izcafzs5mb9-python3.10-azure-mgmt-authorization-2.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-authorization’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-authorization/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Authorization Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-batchai:

got build log for '/nix/store/871sxfakvcjnspr3hfxm7j5f5b9w62wq-python3.10-azure-mgmt-batchai-2.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-batchai’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-batchai/default.nix:33:
```
   |
33 |     description = "This is the Microsoft Azure Batch AI Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-batch:

got build log for '/nix/store/46hzbs85sfxxkdlk3rgysrnhmc1wh4fx-python3.10-azure-mgmt-batch-16.2.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-batch’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-batch/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Batch Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-billing:

got build log for '/nix/store/6hlc2s8xx8a6n2gzc1fgykyg2z80ajxi-python3.10-azure-mgmt-billing-6.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-billing’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-billing/default.nix:39:
```
   |
39 |     description = "This is the Microsoft Azure Billing Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'azure-namespace-package = azure-mgmt-nspkg' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/azure-mgmt-billing/default.nix:39:
```
   |
39 |     description = "This is the Microsoft Azure Billing Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.azure-mgmt-cdn:

got build log for '/nix/store/i2p8chm5gvpmfgs7h7b740mg27j8kfjy-python3.10-azure-mgmt-cdn-12.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-cdn’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-cdn/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure CDN Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-cognitiveservices:

got build log for '/nix/store/bqj8xw5ysfnkdnngxmmvpjcbvl4bbf5p-python3.10-azure-mgmt-cognitiveservices-13.2.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-cognitiveservices’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-cognitiveservices/default.nix:33:
```
   |
33 |     description = "This is the Microsoft Azure Cognitive Services Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-commerce:

got build log for '/nix/store/52xng9c3wm6p5rm2p4jq7if84yapa4qd-python3.10-azure-mgmt-commerce-6.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-commerce’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'wheel==0.30.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/azure-mgmt-commerce/default.nix:41:
```
   |
41 |     description = "This is the Microsoft Azure Commerce Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.azure-mgmt-common:

got build log for '/nix/store/9n1mkhmk8nj9xsajnaafc33i7cwxj05k-python3.10-azure-mgmt-common-0.20.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-common’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-common/default.nix:37:
```
   |
37 |     description = "This is the Microsoft Azure Resource Management common code";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-consumption:

got build log for '/nix/store/dwi506nd5lvzpgrqizf7bwbvrmiz9wms-python3.10-azure-mgmt-consumption-10.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-consumption’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-consumption/default.nix:39:
```
   |
39 |     description = "This is the Microsoft Azure Consumption Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'azure-namespace-package = azure-mgmt-nspkg' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/azure-mgmt-consumption/default.nix:39:
```
   |
39 |     description = "This is the Microsoft Azure Consumption Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.azure-mgmt-containerservice:

got build log for '/nix/store/r7s8w78hcsgqkqx2bmsc63wv31i9s94i-python3.10-azure-mgmt-containerservice-20.3.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-containerservice’:
warning: unused-argument
Unused argument: `azure-mgmt-nspkg`.
Near pkgs/development/python-modules/azure-mgmt-containerservice/default.nix:8:3:
```
  |
8 | , azure-mgmt-nspkg
  |   ^
```
python310Packages.azure-mgmt-cosmosdb:

got build log for '/nix/store/b5z9kzxpqxyxy4765hd8yyn01lrd5smb-python3.10-azure-mgmt-cosmosdb-8.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-cosmosdb’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-cosmosdb/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Cosmos DB Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-datafactory:

got build log for '/nix/store/8hw31ap1qn2rzv370li612n0ir76kxql-python3.10-azure-mgmt-datafactory-2.8.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-datafactory’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-datafactory/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Data Factory Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-datalake-analytics:

got build log for '/nix/store/10gvca2bkf4crl3c1zsqff6bh7y1yy34-python3.10-azure-mgmt-datalake-analytics-0.6.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-datalake-analytics’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-datalake-analytics/default.nix:31:
```
   |
31 |     description = "This is the Microsoft Azure Data Lake Analytics Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-datalake-store:

got build log for '/nix/store/ba8g7nm8msxinq6hpbn7dixyrq0s0zjm-python3.10-azure-mgmt-datalake-store-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-datalake-store’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-datalake-store/default.nix:33:
```
   |
33 |     description = "This is the Microsoft Azure Data Lake Store Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-datamigration:

got build log for '/nix/store/988a3srnh78177lq06ng1zggs5w226rx-python3.10-azure-mgmt-datamigration-10.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-datamigration’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-datamigration/default.nix:37:
```
   |
37 |     description = "This is the Microsoft Azure Data Migration Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-devspaces:

got build log for '/nix/store/avwlffmmd8fwvvvky49qk028ci1wwl9m-python3.10-azure-mgmt-devspaces-0.2.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-devspaces’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-devspaces/default.nix:29:
```
   |
29 |     description = "This is the Microsoft Azure Dev Spaces Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-devtestlabs:

got build log for '/nix/store/97ggar2fid7iwb7fagm1ncn7wxm4b8rz-python3.10-azure-mgmt-devtestlabs-9.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-devtestlabs’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-devtestlabs/default.nix:37:
```
   |
37 |     description = "This is the Microsoft Azure DevTestLabs Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-dns:

got build log for '/nix/store/dddv5b97pn0qrv82nm28mx2m1lm5sjzs-python3.10-azure-mgmt-dns-8.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-dns’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-dns/default.nix:34:
```
   |
34 |     description = "This is the Microsoft Azure DNS Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-eventhub:

got build log for '/nix/store/sdq86k2d6ynrn45zs03rpciisis4r0ls-python3.10-azure-mgmt-eventhub-10.1.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-eventhub’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-eventhub/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure EventHub Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-extendedlocation:

got build log for '/nix/store/lmy3lp974fs7ab9drj3shbkdh1cj6n1h-python3.10-azure-mgmt-extendedlocation-1.1.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-extendedlocation’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-mgmt-extendedlocation/default.nix:26:
```
   |
26 |     description = "Microsoft Azure Extendedlocation Management Client Library for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python310Packages.azure-mgmt-hanaonazure:

got build log for '/nix/store/vzys4cnnffwqv8hjihr9kya7z9jg7wp7-python3.10-azure-mgmt-hanaonazure-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-hanaonazure’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-hanaonazure/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure SAP Hana on Azure Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-iotcentral:

got build log for '/nix/store/ik23606z2wr7azg55pgjxaqby0qrgypq-python3.10-azure-mgmt-iotcentral-9.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-iotcentral’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-iotcentral/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure IoTCentral Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-iothub:

got build log for '/nix/store/fffmn2xhk4frriy823g78rjaagi7pfzm-python3.10-azure-mgmt-iothub-2.3.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-iothub’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-iothub/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure IoTHub Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-iothubprovisioningservices:

got build log for '/nix/store/abxds2arm36rhiafygn9yyf2f7hxwwr1-python3.10-azure-mgmt-iothubprovisioningservices-1.1.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-iothubprovisioningservices’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-iothubprovisioningservices/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure IoTHub Provisioning Services Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-keyvault:

got build log for '/nix/store/m026s5kz1m7q18iiqa2hbz4nln0npk6c-python3.10-azure-mgmt-keyvault-10.1.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-keyvault’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-keyvault/default.nix:39:
```
   |
39 |     description = "This is the Microsoft Azure Key Vault Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-machinelearningcompute:

got build log for '/nix/store/d0cql401mb22mqq2vr2dz5wb8b04msfv-python3.10-azure-mgmt-machinelearningcompute-0.4.1' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-machinelearningcompute’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-machinelearningcompute/default.nix:31:
```
   |
31 |     description = "This is the Microsoft Azure Machine Learning Compute Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-managementgroups:

got build log for '/nix/store/zjr37vlb7qwa65rm10kpmyhc38adp2z7-python3.10-azure-mgmt-managementgroups-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-managementgroups’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-managementgroups/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Management Groups Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-managementpartner:

got build log for '/nix/store/dk2wkllp35zcy2fz41f23g6zyr7xj73i-python3.10-azure-mgmt-managementpartner-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-managementpartner’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-managementpartner/default.nix:31:
```
   |
31 |     description = "This is the Microsoft Azure ManagementPartner Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-maps:

got build log for '/nix/store/akzx52z61gc3lg15ifsl04xvvic0fbnw-python3.10-azure-mgmt-maps-2.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-maps’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-maps/default.nix:33:
```
   |
33 |     description = "This is the Microsoft Azure Maps Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-marketplaceordering:

got build log for '/nix/store/micif39w6dg1lk4s3k1m9p7smc4ql9mh-python3.10-azure-mgmt-marketplaceordering-1.1.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-marketplaceordering’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-marketplaceordering/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Market Place Ordering Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-monitor:

got build log for '/nix/store/4xz6v4szf932wrc37k8imxjfjzjr4z7i-python3.10-azure-mgmt-monitor-4.0.1' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-monitor’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-monitor/default.nix:39:
```
   |
39 |     description = "This is the Microsoft Azure Monitor Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-notificationhubs:

got build log for '/nix/store/91dzkhq3mkdlq9qwlpz7p5h1372a1apr-python3.10-azure-mgmt-notificationhubs-8.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-notificationhubs’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-notificationhubs/default.nix:33:
```
   |
33 |     description = "This is the Microsoft Azure Notification Hubs Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-powerbiembedded:

got build log for '/nix/store/ixn2r66xp23phrgiv5n32lcsls4iz05g-python3.10-azure-mgmt-powerbiembedded-2.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-powerbiembedded’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-powerbiembedded/default.nix:31:
```
   |
31 |     description = "This is the Microsoft Azure Power BI Embedded Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-redis:

got build log for '/nix/store/0ylw33956i69s6w64dh9afzvbk505ymk-python3.10-azure-mgmt-redis-14.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-redis’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-redis/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Redis Cache Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-relay:

got build log for '/nix/store/2pjyx57vx215gjjsa4fvsb9w02fp60wv-python3.10-azure-mgmt-relay-1.1.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-relay’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'azure-namespace-package = azure-mgmt-nspkg' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/azure-mgmt-relay/default.nix:40:
```
   |
40 |     description = "This is the Microsoft Azure Relay Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python310Packages.azure-mgmt-reservations:

got build log for '/nix/store/ql5wn5n5mfqk3n739pn3plpk9zi8fjgn-python3.10-azure-mgmt-reservations-2.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-reservations’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-reservations/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Reservations Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-scheduler:

got build log for '/nix/store/2mdl743jla776yzlh34kzzs8hrd7gqla-python3.10-azure-mgmt-scheduler-2.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-scheduler’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-scheduler/default.nix:31:
```
   |
31 |     description = "This is the Microsoft Azure Scheduler Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-servicebus:

got build log for '/nix/store/z1n9z262ii923q4070xfn6mdz5mrapih-python3.10-azure-mgmt-servicebus-8.1.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-servicebus’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-servicebus/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Service Bus Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-servicefabric:

got build log for '/nix/store/6kqclv81l1y4byr4zh4lw9v0hpmxx8vn-python3.10-azure-mgmt-servicefabric-2.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-servicefabric’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-servicefabric/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Service Fabric Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-servicefabricmanagedclusters:

got build log for '/nix/store/rgkgzj4zh02j11lln3mv0i2qg4zbx45z-python3.10-azure-mgmt-servicefabricmanagedclusters-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-servicefabricmanagedclusters’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-servicefabricmanagedclusters/default.nix:33:
```
   |
33 |     description = "This is the Microsoft Azure Service Fabric Cluster Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-signalr:

got build log for '/nix/store/j28280kjj5lzd6h8b5hy83x6g8y0vmnn-python3.10-azure-mgmt-signalr-1.1.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-signalr’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-signalr/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure SignalR Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-synapse:

got build log for '/nix/store/n993ir5bv0p0vb3kld1wbcnrhlr85821-python3.10-azure-mgmt-synapse-2.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-synapse’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-mgmt-synapse/default.nix:29:
```
   |
29 |     description = "Azure python SDK";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python310Packages.azure-mgmt-trafficmanager:

got build log for '/nix/store/89x51jq0bfmq450gc60yjsll3llfbq1a-python3.10-azure-mgmt-trafficmanager-1.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-trafficmanager’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-trafficmanager/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Traffic Manager Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-mgmt-web:

got build log for '/nix/store/2ynqh6d9jykajj4cjma3y94mkzaza0qv-python3.10-azure-mgmt-web-7.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-mgmt-web’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-web/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Web Apps Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-servicefabric:

got build log for '/nix/store/pd3p588nyr4707ymz69dz33c3gvyvjy1-python3.10-azure-servicefabric-8.2.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-servicefabric’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-servicefabric/default.nix:27:
```
   |
27 |     description = "This project provides a client library in Python that makes it easy to consume Microsoft Azure Storage services";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-storage-blob:

got build log for '/nix/store/b92cg0daharyj1ylvspcf0i0pc5j9d25-python3.10-azure-storage-blob-12.13.1' from 'daemon'
When evaluating attribute ‘python310Packages.azure-storage-blob’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-storage-blob/default.nix:33:
```
   |
33 |     description = "Client library for Microsoft Azure Storage services containing the blob service APIs";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.azure-synapse-managedprivateendpoints:

got build log for '/nix/store/xcyddgz1ghjx65hsin3s1y1px4x07pi0-python3.10-azure-synapse-managedprivateendpoints-0.4.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-synapse-managedprivateendpoints’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-synapse-managedprivateendpoints/default.nix:28:
```
   |
28 |     description = "Microsoft Azure Synapse Managed Private Endpoints Client Library for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python310Packages.azure-synapse-spark:

got build log for '/nix/store/l8bs0f2zqyd951s2vw9rj906lij8kjdf-python3.10-azure-synapse-spark-0.7.0' from 'daemon'
When evaluating attribute ‘python310Packages.azure-synapse-spark’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-synapse-spark/default.nix:26:
```
   |
26 |     description = "Azure python SDK";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python310Packages.celery-redbeat:

got build log for '/nix/store/qam46z58szjl1hs7v3sx2x8qi10crc5b-python3.10-celery-redbeat-2.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.celery-redbeat’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/development/python-modules/celery-redbeat/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
python310Packages.django-raster:

got build log for '/nix/store/sf42czvvdbx75mnzi58gs8761kbsymxg-python3.10-django-raster-0.8.1' from 'daemon'
When evaluating attribute ‘python310Packages.django-raster’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-raster/default.nix:23:3:
```
   |
23 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-raster/default.nix:24:
```
   |
24 |     description = "Basic raster data integration for Django";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.djmail:

got build log for '/nix/store/kg586ga6lrh0vf933fg7a202hsx16jky-python3.10-djmail-2.0.0' from 'daemon'
When evaluating attribute ‘python310Packages.djmail’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/djmail/default.nix:10:3:
```
   |
10 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/djmail/default.nix:11:
```
   |
11 |     description = "Simple, powerfull and nonobstructive django email middleware";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python310Packages.gensim:

got build log for '/nix/store/fdx1xpar4k29axpjhwiky2kb62hr3w17-python3.10-gensim-4.2.0' from 'daemon'
When evaluating attribute ‘python310Packages.gensim’:
warning: unused-argument
Unused argument: `testfixtures`.
Near pkgs/development/python-modules/gensim/default.nix:9:3:
```
  |
9 | , testfixtures
  |   ^
```
python310Packages.spacy:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/spacy/default.nix:94:5:
```
   |
94 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python310Packages.spacy-loggers:

warning: unused-argument
Unused argument: `callPackage`.
Near pkgs/development/python-modules/spacy-loggers/default.nix:2:3:
```
  |
2 | , callPackage
  |   ^
```
python310Packages.spacy-transformers:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/spacy-transformers/default.nix:54:5:
```
   |
54 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.azure-appconfiguration:

got build log for '/nix/store/qm1r985pxa7wbc648csmzccm1hmv4kbq-python3.9-azure-appconfiguration-1.3.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-appconfiguration’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-appconfiguration/default.nix:23:
```
   |
23 |     description = "Microsoft App Configuration Data Library for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python39Packages.azure-applicationinsights:

got build log for '/nix/store/amdvyr6dn32ww39hg798sbqfqz8lk1p9-python3.9-azure-applicationinsights-0.1.1' from 'daemon'
When evaluating attribute ‘python39Packages.azure-applicationinsights’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-applicationinsights/default.nix:27:
```
   |
27 |     description = "This is the Microsoft Azure Application Insights Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-functions-devops-build:

got build log for '/nix/store/409zhsfnwmv1sf7xhwr9vlrkmk3vgfjh-python3.9-azure-functions-devops-build-0.0.22' from 'daemon'
When evaluating attribute ‘python39Packages.azure-functions-devops-build’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-functions-devops-build/default.nix:25:
```
   |
25 |     description = "Integrate Azure Functions with Azure DevOps. Specifically made for the Azure CLI";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-graphrbac:

got build log for '/nix/store/8m05v5c35scmjxrb0kaz91ppak5yfnq2-python3.9-azure-graphrbac-0.61.1' from 'daemon'
When evaluating attribute ‘python39Packages.azure-graphrbac’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-graphrbac/default.nix:29:
```
   |
29 |     description = "This is the Microsoft Azure Graph RBAC Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-keyvault-secrets:

got build log for '/nix/store/fhlbp1zk9jszkyyj8h3vd3ij0nvd8yxz-python3.9-azure-keyvault-secrets-4.6.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-keyvault-secrets’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-keyvault-secrets/default.nix:37:
```
   |
37 |     description = "Microsoft Azure Key Vault Secrets Client Library for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-loganalytics:

got build log for '/nix/store/z4jbjxgcdrjxqqwdv7qc30sjcfzdiwbd-python3.9-azure-loganalytics-0.1.1' from 'daemon'
When evaluating attribute ‘python39Packages.azure-loganalytics’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-loganalytics/default.nix:29:
```
   |
29 |     description = "This is the Microsoft Azure Log Analytics Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-advisor:

got build log for '/nix/store/9bhr7hg3pvzbmycr87a8z70qw1mgxagr-python3.9-azure-mgmt-advisor-9.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-advisor’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-advisor/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Advisor Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-applicationinsights:

got build log for '/nix/store/plzynpq9rwcbgjj0li8yw79m4vjan391-python3.9-azure-mgmt-applicationinsights-3.1.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-applicationinsights’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-applicationinsights/default.nix:37:
```
   |
37 |     description = "This is the Microsoft Azure Application Insights Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-authorization:

got build log for '/nix/store/3y4miyd98n8m8d3b9gjdhxxjviav2zvz-python3.9-azure-mgmt-authorization-2.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-authorization’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-authorization/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Authorization Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-batchai:

got build log for '/nix/store/imsbc8xhl98gkpf6b9ixp9caj9hwi6q3-python3.9-azure-mgmt-batchai-2.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-batchai’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-batchai/default.nix:33:
```
   |
33 |     description = "This is the Microsoft Azure Batch AI Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-batch:

got build log for '/nix/store/k3qy67pgh66ni5qws4hd2f2ddd0jm3x2-python3.9-azure-mgmt-batch-16.2.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-batch’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-batch/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Batch Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-billing:

got build log for '/nix/store/cc2ld255q8ky7zi23x788px4rp57b4cd-python3.9-azure-mgmt-billing-6.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-billing’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-billing/default.nix:39:
```
   |
39 |     description = "This is the Microsoft Azure Billing Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'azure-namespace-package = azure-mgmt-nspkg' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/azure-mgmt-billing/default.nix:39:
```
   |
39 |     description = "This is the Microsoft Azure Billing Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.azure-mgmt-cdn:

got build log for '/nix/store/67m092b50i5gydnp25gckr180rwjknnb-python3.9-azure-mgmt-cdn-12.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-cdn’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-cdn/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure CDN Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-cognitiveservices:

got build log for '/nix/store/9mkfwflhrlsfn16y8bbv9qx50qgw6ic3-python3.9-azure-mgmt-cognitiveservices-13.2.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-cognitiveservices’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-cognitiveservices/default.nix:33:
```
   |
33 |     description = "This is the Microsoft Azure Cognitive Services Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-commerce:

got build log for '/nix/store/nf0apk2hhdfvrynzpx49d22iajgwzl91-python3.9-azure-mgmt-commerce-6.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-commerce’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'wheel==0.30.0' doesn't match anything in file 'setup.py'
Near pkgs/development/python-modules/azure-mgmt-commerce/default.nix:41:
```
   |
41 |     description = "This is the Microsoft Azure Commerce Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.azure-mgmt-common:

got build log for '/nix/store/0dxy5jplykpnqki5h0qprwwkw28iyf5r-python3.9-azure-mgmt-common-0.20.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-common’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-common/default.nix:37:
```
   |
37 |     description = "This is the Microsoft Azure Resource Management common code";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-consumption:

got build log for '/nix/store/yzhqjyymsyr32pi0a3x49x991hiwsha9-python3.9-azure-mgmt-consumption-10.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-consumption’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-consumption/default.nix:39:
```
   |
39 |     description = "This is the Microsoft Azure Consumption Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'azure-namespace-package = azure-mgmt-nspkg' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/azure-mgmt-consumption/default.nix:39:
```
   |
39 |     description = "This is the Microsoft Azure Consumption Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.azure-mgmt-containerservice:

got build log for '/nix/store/ygl9bysyv2vx1w7irj1rpvyvsq3yiqwh-python3.9-azure-mgmt-containerservice-20.3.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-containerservice’:
warning: unused-argument
Unused argument: `azure-mgmt-nspkg`.
Near pkgs/development/python-modules/azure-mgmt-containerservice/default.nix:8:3:
```
  |
8 | , azure-mgmt-nspkg
  |   ^
```
python39Packages.azure-mgmt-cosmosdb:

got build log for '/nix/store/rgp0dqyh34pvp13h9yk6kr4s39r3kwfg-python3.9-azure-mgmt-cosmosdb-8.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-cosmosdb’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-cosmosdb/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Cosmos DB Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-datafactory:

got build log for '/nix/store/i48rry0z3a0rcqkj8373nisah4ghlacf-python3.9-azure-mgmt-datafactory-2.8.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-datafactory’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-datafactory/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Data Factory Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-datalake-analytics:

got build log for '/nix/store/7c3yv99y88h2wrw9vghq7fggbj5yk8ks-python3.9-azure-mgmt-datalake-analytics-0.6.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-datalake-analytics’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-datalake-analytics/default.nix:31:
```
   |
31 |     description = "This is the Microsoft Azure Data Lake Analytics Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-datalake-store:

got build log for '/nix/store/smkpxbwqdsdxr8544k42p2dh2dkwqb6d-python3.9-azure-mgmt-datalake-store-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-datalake-store’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-datalake-store/default.nix:33:
```
   |
33 |     description = "This is the Microsoft Azure Data Lake Store Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-datamigration:

got build log for '/nix/store/fyzcc8agzb5f2xf29j6fy2bm7s5zhi9g-python3.9-azure-mgmt-datamigration-10.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-datamigration’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-datamigration/default.nix:37:
```
   |
37 |     description = "This is the Microsoft Azure Data Migration Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-devspaces:

got build log for '/nix/store/18m720bsgl251l730nxmycl52sds2h5x-python3.9-azure-mgmt-devspaces-0.2.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-devspaces’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-devspaces/default.nix:29:
```
   |
29 |     description = "This is the Microsoft Azure Dev Spaces Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-devtestlabs:

got build log for '/nix/store/4vmnjymyx845i8nlsc7ava3crjl0663l-python3.9-azure-mgmt-devtestlabs-9.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-devtestlabs’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-devtestlabs/default.nix:37:
```
   |
37 |     description = "This is the Microsoft Azure DevTestLabs Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-dns:

got build log for '/nix/store/0wsy5zwld0v3vyc9z8x3s7m95n23imr8-python3.9-azure-mgmt-dns-8.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-dns’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-dns/default.nix:34:
```
   |
34 |     description = "This is the Microsoft Azure DNS Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-eventhub:

got build log for '/nix/store/ka6il9g2n9wch58i8dq865yzzcznys9h-python3.9-azure-mgmt-eventhub-10.1.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-eventhub’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-eventhub/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure EventHub Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-extendedlocation:

got build log for '/nix/store/90pmx95jgkqxv7iikgcy8nhf2h4n025j-python3.9-azure-mgmt-extendedlocation-1.1.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-extendedlocation’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-mgmt-extendedlocation/default.nix:26:
```
   |
26 |     description = "Microsoft Azure Extendedlocation Management Client Library for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python39Packages.azure-mgmt-hanaonazure:

got build log for '/nix/store/hvv6m8va3gik469i3s24y7yv89x4qy4v-python3.9-azure-mgmt-hanaonazure-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-hanaonazure’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-hanaonazure/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure SAP Hana on Azure Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-iotcentral:

got build log for '/nix/store/i4h4a712zcvc4sw33af1j0jm45ph41na-python3.9-azure-mgmt-iotcentral-9.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-iotcentral’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-iotcentral/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure IoTCentral Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-iothub:

got build log for '/nix/store/bwknmh9kdsaf7f7fia1jmwrffj3axjqc-python3.9-azure-mgmt-iothub-2.3.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-iothub’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-iothub/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure IoTHub Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-iothubprovisioningservices:

got build log for '/nix/store/j53p5n6nfbbd4z1dm3i7qhk394pcc4fi-python3.9-azure-mgmt-iothubprovisioningservices-1.1.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-iothubprovisioningservices’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-iothubprovisioningservices/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure IoTHub Provisioning Services Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-keyvault:

got build log for '/nix/store/vrl57gvlb9ashbdwvgh25i2cfm1z4fbw-python3.9-azure-mgmt-keyvault-10.1.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-keyvault’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-keyvault/default.nix:39:
```
   |
39 |     description = "This is the Microsoft Azure Key Vault Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-machinelearningcompute:

got build log for '/nix/store/v128vwfj1sqc53nzydp6yr5c2223z2g6-python3.9-azure-mgmt-machinelearningcompute-0.4.1' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-machinelearningcompute’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-machinelearningcompute/default.nix:31:
```
   |
31 |     description = "This is the Microsoft Azure Machine Learning Compute Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-managementgroups:

got build log for '/nix/store/856darijsd9sr111jsnahmd7ashd0h6b-python3.9-azure-mgmt-managementgroups-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-managementgroups’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-managementgroups/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Management Groups Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-managementpartner:

got build log for '/nix/store/409aqd41s7k3jk558zbrhhzv692cgr3a-python3.9-azure-mgmt-managementpartner-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-managementpartner’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-managementpartner/default.nix:31:
```
   |
31 |     description = "This is the Microsoft Azure ManagementPartner Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-maps:

got build log for '/nix/store/akd2lghfnkv6036h2pghlb6j1v07ixs5-python3.9-azure-mgmt-maps-2.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-maps’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-maps/default.nix:33:
```
   |
33 |     description = "This is the Microsoft Azure Maps Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-marketplaceordering:

got build log for '/nix/store/0z0gqwakjwjjx8hcn42s1vz5qlym0nd9-python3.9-azure-mgmt-marketplaceordering-1.1.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-marketplaceordering’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-marketplaceordering/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Market Place Ordering Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-monitor:

got build log for '/nix/store/rjx8r3dfbkdjss8c5z08afj8bhf39v6b-python3.9-azure-mgmt-monitor-4.0.1' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-monitor’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-monitor/default.nix:39:
```
   |
39 |     description = "This is the Microsoft Azure Monitor Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-notificationhubs:

got build log for '/nix/store/015mz6bpcs00wfswlj1dlz08w6nfc9nn-python3.9-azure-mgmt-notificationhubs-8.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-notificationhubs’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-notificationhubs/default.nix:33:
```
   |
33 |     description = "This is the Microsoft Azure Notification Hubs Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-powerbiembedded:

got build log for '/nix/store/0846fgjfzc1rs42297b6xd6jms2p5i38-python3.9-azure-mgmt-powerbiembedded-2.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-powerbiembedded’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-powerbiembedded/default.nix:31:
```
   |
31 |     description = "This is the Microsoft Azure Power BI Embedded Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-redis:

got build log for '/nix/store/f1l9cjzlz2cmk3986lnm8cwwnhf3apdv-python3.9-azure-mgmt-redis-14.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-redis’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-redis/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Redis Cache Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-relay:

got build log for '/nix/store/ysinazvmjhs7979h8y0dhcwaxbbiffd8-python3.9-azure-mgmt-relay-1.1.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-relay’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'azure-namespace-package = azure-mgmt-nspkg' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/azure-mgmt-relay/default.nix:40:
```
   |
40 |     description = "This is the Microsoft Azure Relay Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.azure-mgmt-reservations:

got build log for '/nix/store/4q4wwyvmr8qald5cx1pwxgis61k4ihdg-python3.9-azure-mgmt-reservations-2.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-reservations’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-reservations/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Reservations Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-scheduler:

got build log for '/nix/store/bf622i5qmf8dna36fgavsq98annh9wc8-python3.9-azure-mgmt-scheduler-2.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-scheduler’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-scheduler/default.nix:31:
```
   |
31 |     description = "This is the Microsoft Azure Scheduler Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-servicebus:

got build log for '/nix/store/fg0gvva4cljfbavs18z18v8a4qj17ay3-python3.9-azure-mgmt-servicebus-8.1.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-servicebus’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-servicebus/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Service Bus Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-servicefabric:

got build log for '/nix/store/83lgrsi4b89fw4wxswmfw7kq37zhs61g-python3.9-azure-mgmt-servicefabric-2.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-servicefabric’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-servicefabric/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Service Fabric Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-servicefabricmanagedclusters:

got build log for '/nix/store/373mvabv9ya23xwnacfn0z8fqpri550b-python3.9-azure-mgmt-servicefabricmanagedclusters-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-servicefabricmanagedclusters’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-servicefabricmanagedclusters/default.nix:33:
```
   |
33 |     description = "This is the Microsoft Azure Service Fabric Cluster Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-signalr:

got build log for '/nix/store/3223gwdsdpfpgyzd0yrr1h6m874lja17-python3.9-azure-mgmt-signalr-1.1.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-signalr’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-signalr/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure SignalR Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-synapse:

got build log for '/nix/store/5q8cv4js6wzv1r94h3f5dcqwmpsw8bhr-python3.9-azure-mgmt-synapse-2.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-synapse’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.001s’
Near pkgs/development/python-modules/azure-mgmt-synapse/default.nix:29:
```
   |
29 |     description = "Azure python SDK";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python39Packages.azure-mgmt-trafficmanager:

got build log for '/nix/store/0kpr18s5p7frfghx0sy37nqbxm6fn9kf-python3.9-azure-mgmt-trafficmanager-1.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-trafficmanager’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-trafficmanager/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Traffic Manager Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-mgmt-web:

got build log for '/nix/store/d4ry7qa9crzl81l0wqh4hlmsxai3ii3k-python3.9-azure-mgmt-web-7.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-mgmt-web’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-web/default.nix:35:
```
   |
35 |     description = "This is the Microsoft Azure Web Apps Management Client Library";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-servicefabric:

got build log for '/nix/store/86nlln2w0s55f4fxa3m07yphgwcq4qc5-python3.9-azure-servicefabric-8.2.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-servicefabric’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-servicefabric/default.nix:27:
```
   |
27 |     description = "This project provides a client library in Python that makes it easy to consume Microsoft Azure Storage services";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-storage-blob:

got build log for '/nix/store/vvplgik1mvqq0nz2pqs8y8r1k6z7yixa-python3.9-azure-storage-blob-12.13.1' from 'daemon'
When evaluating attribute ‘python39Packages.azure-storage-blob’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-storage-blob/default.nix:33:
```
   |
33 |     description = "Client library for Microsoft Azure Storage services containing the blob service APIs";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.azure-synapse-managedprivateendpoints:

got build log for '/nix/store/zlv7r953gwjm0jbnn028si66b6fyymka-python3.9-azure-synapse-managedprivateendpoints-0.4.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-synapse-managedprivateendpoints’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-synapse-managedprivateendpoints/default.nix:28:
```
   |
28 |     description = "Microsoft Azure Synapse Managed Private Endpoints Client Library for Python";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python39Packages.azure-synapse-spark:

got build log for '/nix/store/awlclfydfpndrffqv106nalmha4ndlwv-python3.9-azure-synapse-spark-0.7.0' from 'daemon'
When evaluating attribute ‘python39Packages.azure-synapse-spark’:
warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-synapse-spark/default.nix:26:
```
   |
26 |     description = "Azure python SDK";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

python39Packages.celery-redbeat:

got build log for '/nix/store/dwp0xfgf6c7jvwhxwxz2bdsvk738w2w0-python3.9-celery-redbeat-2.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.celery-redbeat’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/development/python-modules/celery-redbeat/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
python39Packages.django-raster:

got build log for '/nix/store/ba9h4mnlhq5dh425mp02bz7hlfr4p98l-python3.9-django-raster-0.8.1' from 'daemon'
When evaluating attribute ‘python39Packages.django-raster’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-raster/default.nix:23:3:
```
   |
23 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-raster/default.nix:24:
```
   |
24 |     description = "Basic raster data integration for Django";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.djmail:

got build log for '/nix/store/6i9920njgvmx995ldyfd3b4gskyl98yn-python3.9-djmail-2.0.0' from 'daemon'
When evaluating attribute ‘python39Packages.djmail’:
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/djmail/default.nix:10:3:
```
   |
10 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/djmail/default.nix:11:
```
   |
11 |     description = "Simple, powerfull and nonobstructive django email middleware";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.gensim:

got build log for '/nix/store/9ynh09yyvayq1zq388bac9k7vmfr87dy-python3.9-gensim-4.2.0' from 'daemon'
When evaluating attribute ‘python39Packages.gensim’:
warning: unused-argument
Unused argument: `testfixtures`.
Near pkgs/development/python-modules/gensim/default.nix:9:3:
```
  |
9 | , testfixtures
  |   ^
```
python39Packages.parsedmarc:

got build log for '/nix/store/5yra6w7gllb2vrihrlargr702dmc0k37-python3.9-parsedmarc-8.2.0' from 'daemon'
When evaluating attribute ‘python39Packages.parsedmarc’:
warning: unused-argument
Unused argument: `python`.
Near pkgs/development/python-modules/parsedmarc/default.nix:6:3:
```
  |
6 | , python
  |   ^
```
python39Packages.spacy:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/spacy/default.nix:94:5:
```
   |
94 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.spacy-loggers:

warning: unused-argument
Unused argument: `callPackage`.
Near pkgs/development/python-modules/spacy-loggers/default.nix:2:3:
```
  |
2 | , callPackage
  |   ^
```
python39Packages.spacy-transformers:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/spacy-transformers/default.nix:54:5:
```
   |
54 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
