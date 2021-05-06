From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] azure-cli,python3Packages.azure*: bump
Date: Thu, 06 May 2021 07:37:04 +0000
Message-ID: <121889.c833302597@nixpkgs.nixlore.dev>
In-Reply-To: <121889@nixpkgs.nixlore.dev>
References: <121889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121889#issuecomment-833302597
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121889` at a830ef2c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.snowflake-connector-python <https://gist.github.com/fe8b950db71e91472fa8ee904ef26dfa>
- python38Packages.snowflake-sqlalchemy <https://gist.github.com/e8f585a34f2a06682aab3568dcc423ee>
- python39Packages.snowflake-connector-python <https://gist.github.com/06344b2d1486dfbdb0defb8d797c7544>
- python39Packages.snowflake-sqlalchemy <https://gist.github.com/f84b992dc9a71f722d6a08550f839813>

  219 packages built successfully:

- appdaemon
- azure-cli
- dvc-with-remotes
- python38Packages.azure-appconfiguration
- python38Packages.azure-applicationinsights
- python38Packages.azure-batch
- python38Packages.azure-common
- python38Packages.azure-core
- python38Packages.azure-cosmosdb-table
- python38Packages.azure-datalake-store
- python38Packages.azure-eventgrid
- python38Packages.azure-graphrbac
- python38Packages.azure-identity
- python38Packages.azure-keyvault
- python38Packages.azure-keyvault-administration
- python38Packages.azure-keyvault-certificates
- python38Packages.azure-keyvault-keys
- python38Packages.azure-keyvault-secrets
- python38Packages.azure-loganalytics
- python38Packages.azure-mgmt-advisor
- python38Packages.azure-mgmt-apimanagement
- python38Packages.azure-mgmt-appconfiguration
- python38Packages.azure-mgmt-applicationinsights
- python38Packages.azure-mgmt-authorization
- python38Packages.azure-mgmt-batch
- python38Packages.azure-mgmt-batchai
- python38Packages.azure-mgmt-billing
- python38Packages.azure-mgmt-botservice
- python38Packages.azure-mgmt-cdn
- python38Packages.azure-mgmt-cognitiveservices
- python38Packages.azure-mgmt-commerce
- python38Packages.azure-mgmt-common
- python38Packages.azure-mgmt-compute
- python38Packages.azure-mgmt-consumption
- python38Packages.azure-mgmt-containerinstance
- python38Packages.azure-mgmt-containerregistry
- python38Packages.azure-mgmt-containerservice
- python38Packages.azure-mgmt-core
- python38Packages.azure-mgmt-cosmosdb
- python38Packages.azure-mgmt-databoxedge
- python38Packages.azure-mgmt-datafactory
- python38Packages.azure-mgmt-datalake-analytics
- python38Packages.azure-mgmt-datalake-store
- python38Packages.azure-mgmt-datamigration
- python38Packages.azure-mgmt-deploymentmanager
- python38Packages.azure-mgmt-devspaces
- python38Packages.azure-mgmt-devtestlabs
- python38Packages.azure-mgmt-dns
- python38Packages.azure-mgmt-eventgrid
- python38Packages.azure-mgmt-eventhub
- python38Packages.azure-mgmt-hanaonazure
- python38Packages.azure-mgmt-hdinsight
- python38Packages.azure-mgmt-imagebuilder
- python38Packages.azure-mgmt-iotcentral
- python38Packages.azure-mgmt-iothub
- python38Packages.azure-mgmt-iothubprovisioningservices
- python38Packages.azure-mgmt-keyvault
- python38Packages.azure-mgmt-kusto
- python38Packages.azure-mgmt-loganalytics
- python38Packages.azure-mgmt-logic
- python38Packages.azure-mgmt-machinelearningcompute
- python38Packages.azure-mgmt-managedservices
- python38Packages.azure-mgmt-managementgroups
- python38Packages.azure-mgmt-managementpartner
- python38Packages.azure-mgmt-maps
- python38Packages.azure-mgmt-marketplaceordering
- python38Packages.azure-mgmt-media
- python38Packages.azure-mgmt-monitor
- python38Packages.azure-mgmt-msi
- python38Packages.azure-mgmt-netapp
- python38Packages.azure-mgmt-network
- python38Packages.azure-mgmt-notificationhubs
- python38Packages.azure-mgmt-policyinsights
- python38Packages.azure-mgmt-powerbiembedded
- python38Packages.azure-mgmt-privatedns
- python38Packages.azure-mgmt-rdbms
- python38Packages.azure-mgmt-recoveryservices
- python38Packages.azure-mgmt-recoveryservicesbackup
- python38Packages.azure-mgmt-redhatopenshift
- python38Packages.azure-mgmt-redis
- python38Packages.azure-mgmt-relay
- python38Packages.azure-mgmt-reservations
- python38Packages.azure-mgmt-resource
- python38Packages.azure-mgmt-scheduler
- python38Packages.azure-mgmt-search
- python38Packages.azure-mgmt-security
- python38Packages.azure-mgmt-servicebus
- python38Packages.azure-mgmt-servicefabric
- python38Packages.azure-mgmt-servicefabricmanagedclusters
- python38Packages.azure-mgmt-signalr
- python38Packages.azure-mgmt-sql
- python38Packages.azure-mgmt-sqlvirtualmachine
- python38Packages.azure-mgmt-storage
- python38Packages.azure-mgmt-subscription
- python38Packages.azure-mgmt-synapse
- python38Packages.azure-mgmt-trafficmanager
- python38Packages.azure-mgmt-web
- python38Packages.azure-multiapi-storage
- python38Packages.azure-servicebus
- python38Packages.azure-servicefabric
- python38Packages.azure-servicemanagement-legacy
- python38Packages.azure-storage
- python38Packages.azure-storage-blob
- python38Packages.azure-storage-common
- python38Packages.azure-storage-file
- python38Packages.azure-storage-file-share
- python38Packages.azure-storage-queue
- python38Packages.azure-synapse-accesscontrol
- python38Packages.azure-synapse-artifacts
- python38Packages.azure-synapse-spark
- python38Packages.uamqp
- python39Packages.azure-appconfiguration
- python39Packages.azure-applicationinsights
- python39Packages.azure-batch
- python39Packages.azure-common
- python39Packages.azure-core
- python39Packages.azure-cosmosdb-table
- python39Packages.azure-datalake-store
- python39Packages.azure-eventgrid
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
- python39Packages.azure-servicemanagement-legacy
- python39Packages.azure-storage
- python39Packages.azure-storage-blob
- python39Packages.azure-storage-common
- python39Packages.azure-storage-file
- python39Packages.azure-storage-file-share
- python39Packages.azure-storage-queue
- python39Packages.azure-synapse-accesscontrol
- python39Packages.azure-synapse-artifacts
- python39Packages.azure-synapse-spark
- python39Packages.uamqp

  35 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-hanaonazure/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure SAP Hana on Azure Management Client Library";
   | ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-storage/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-keyvault/default.nix:37:0:
```
   |
37 |     description = "This is the Microsoft Azure Key Vault Management Client Library";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-servicefabric/default.nix:27:0:
```
   |
27 |     description = "This project provides a client library in Python that makes it easy to consume Microsoft Azure Storage services";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'cryptography>=2.3.1,<3.0.0' doesn't match anything in file 'setup.py'
Near pkgs/tools/admin/azure-cli/default.nix:259:0:
```
    |
259 |     description = "Next generation multi-platform command line experience for Azure";
    | ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-servicefabricmanagedclusters/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-storage-blob/default.nix:33:0:
```
   |
33 |     description = "Client library for Microsoft Azure Storage services containing the blob service APIs";
   | ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-keyvault/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-dns/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-datamigration/default.nix:38:0:
```
   |
38 |     description = "This is the Microsoft Azure Data Migration Client Library";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-cdn/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure CDN Management Client Library";
   | ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-loganalytics/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-dns/default.nix:36:0:
```
   |
36 |     description = "This is the Microsoft Azure DNS Management Client Library";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-common/default.nix:33:0:
```
   |
33 |     description = "This is the Microsoft Azure common code";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-datalake-store/default.nix:34:0:
```
   |
34 |     description = "This project is the Python filesystem library for Azure Data Lake Store";
   | ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-datamigration/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-storage/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-containerservice/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Container Service Management Client Library";
   | ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-keyvault/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
- warning: unused-argument

Unused argument: `futures`.
Near pkgs/development/python-modules/azure-storage-file-share/default.nix:10:3:
```
   |
10 | , futures ? null
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-loganalytics/default.nix:37:0:
```
   |
37 |     description = "This is the Microsoft Azure Log Analytics Management Client Library";
   | ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-maps/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-mgmt-synapse/default.nix:29:0:
```
   |
29 |     description = "Azure python SDK";
   | ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-servicefabricmanagedclusters/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-storage/default.nix:32:0:
```
   |
32 |     description = "Microsoft Azure SDK for Python";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/uamqp/default.nix:27:5:
```
   |
27 |     (fetchpatch {
   |     ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-maps/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-loganalytics/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-compute/default.nix:29:0:
```
   |
29 |     description = "This is the Microsoft Azure Compute Management Client Library";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-maps/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Maps Client Library";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-servicefabricmanagedclusters/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Service Fabric Cluster Management Client Library";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-synapse-artifacts/default.nix:26:0:
```
   |
26 |     description = "Microsoft Azure Synapse Artifacts Client Library for Python";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/uamqp/default.nix:57:0:
```
   |
57 |     description = "An AMQP 1.0 client library for Python";
   | ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-dns/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-cosmosdb/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Cosmos DB Management Client Library";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121889` at a830ef2c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.snowflake-connector-python <https://gist.github.com/f5fe517c28e6743f9d56b8b589d7768b>
- python38Packages.snowflake-sqlalchemy <https://gist.github.com/f35f75898e92111456486ceba0909f17>
- python39Packages.snowflake-connector-python <https://gist.github.com/f1b919902166538ff5093d723b63bfa4>
- python39Packages.snowflake-sqlalchemy <https://gist.github.com/ac434bc6ee52682d159501aa7324ab35>

  219 packages built successfully:

- appdaemon
- azure-cli
- dvc-with-remotes
- python38Packages.azure-appconfiguration
- python38Packages.azure-applicationinsights
- python38Packages.azure-batch
- python38Packages.azure-common
- python38Packages.azure-core
- python38Packages.azure-cosmosdb-table
- python38Packages.azure-datalake-store
- python38Packages.azure-eventgrid
- python38Packages.azure-graphrbac
- python38Packages.azure-identity
- python38Packages.azure-keyvault
- python38Packages.azure-keyvault-administration
- python38Packages.azure-keyvault-certificates
- python38Packages.azure-keyvault-keys
- python38Packages.azure-keyvault-secrets
- python38Packages.azure-loganalytics
- python38Packages.azure-mgmt-advisor
- python38Packages.azure-mgmt-apimanagement
- python38Packages.azure-mgmt-appconfiguration
- python38Packages.azure-mgmt-applicationinsights
- python38Packages.azure-mgmt-authorization
- python38Packages.azure-mgmt-batch
- python38Packages.azure-mgmt-batchai
- python38Packages.azure-mgmt-billing
- python38Packages.azure-mgmt-botservice
- python38Packages.azure-mgmt-cdn
- python38Packages.azure-mgmt-cognitiveservices
- python38Packages.azure-mgmt-commerce
- python38Packages.azure-mgmt-common
- python38Packages.azure-mgmt-compute
- python38Packages.azure-mgmt-consumption
- python38Packages.azure-mgmt-containerinstance
- python38Packages.azure-mgmt-containerregistry
- python38Packages.azure-mgmt-containerservice
- python38Packages.azure-mgmt-core
- python38Packages.azure-mgmt-cosmosdb
- python38Packages.azure-mgmt-databoxedge
- python38Packages.azure-mgmt-datafactory
- python38Packages.azure-mgmt-datalake-analytics
- python38Packages.azure-mgmt-datalake-store
- python38Packages.azure-mgmt-datamigration
- python38Packages.azure-mgmt-deploymentmanager
- python38Packages.azure-mgmt-devspaces
- python38Packages.azure-mgmt-devtestlabs
- python38Packages.azure-mgmt-dns
- python38Packages.azure-mgmt-eventgrid
- python38Packages.azure-mgmt-eventhub
- python38Packages.azure-mgmt-hanaonazure
- python38Packages.azure-mgmt-hdinsight
- python38Packages.azure-mgmt-imagebuilder
- python38Packages.azure-mgmt-iotcentral
- python38Packages.azure-mgmt-iothub
- python38Packages.azure-mgmt-iothubprovisioningservices
- python38Packages.azure-mgmt-keyvault
- python38Packages.azure-mgmt-kusto
- python38Packages.azure-mgmt-loganalytics
- python38Packages.azure-mgmt-logic
- python38Packages.azure-mgmt-machinelearningcompute
- python38Packages.azure-mgmt-managedservices
- python38Packages.azure-mgmt-managementgroups
- python38Packages.azure-mgmt-managementpartner
- python38Packages.azure-mgmt-maps
- python38Packages.azure-mgmt-marketplaceordering
- python38Packages.azure-mgmt-media
- python38Packages.azure-mgmt-monitor
- python38Packages.azure-mgmt-msi
- python38Packages.azure-mgmt-netapp
- python38Packages.azure-mgmt-network
- python38Packages.azure-mgmt-notificationhubs
- python38Packages.azure-mgmt-policyinsights
- python38Packages.azure-mgmt-powerbiembedded
- python38Packages.azure-mgmt-privatedns
- python38Packages.azure-mgmt-rdbms
- python38Packages.azure-mgmt-recoveryservices
- python38Packages.azure-mgmt-recoveryservicesbackup
- python38Packages.azure-mgmt-redhatopenshift
- python38Packages.azure-mgmt-redis
- python38Packages.azure-mgmt-relay
- python38Packages.azure-mgmt-reservations
- python38Packages.azure-mgmt-resource
- python38Packages.azure-mgmt-scheduler
- python38Packages.azure-mgmt-search
- python38Packages.azure-mgmt-security
- python38Packages.azure-mgmt-servicebus
- python38Packages.azure-mgmt-servicefabric
- python38Packages.azure-mgmt-servicefabricmanagedclusters
- python38Packages.azure-mgmt-signalr
- python38Packages.azure-mgmt-sql
- python38Packages.azure-mgmt-sqlvirtualmachine
- python38Packages.azure-mgmt-storage
- python38Packages.azure-mgmt-subscription
- python38Packages.azure-mgmt-synapse
- python38Packages.azure-mgmt-trafficmanager
- python38Packages.azure-mgmt-web
- python38Packages.azure-multiapi-storage
- python38Packages.azure-servicebus
- python38Packages.azure-servicefabric
- python38Packages.azure-servicemanagement-legacy
- python38Packages.azure-storage
- python38Packages.azure-storage-blob
- python38Packages.azure-storage-common
- python38Packages.azure-storage-file
- python38Packages.azure-storage-file-share
- python38Packages.azure-storage-queue
- python38Packages.azure-synapse-accesscontrol
- python38Packages.azure-synapse-artifacts
- python38Packages.azure-synapse-spark
- python38Packages.uamqp
- python39Packages.azure-appconfiguration
- python39Packages.azure-applicationinsights
- python39Packages.azure-batch
- python39Packages.azure-common
- python39Packages.azure-core
- python39Packages.azure-cosmosdb-table
- python39Packages.azure-datalake-store
- python39Packages.azure-eventgrid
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
- python39Packages.azure-servicemanagement-legacy
- python39Packages.azure-storage
- python39Packages.azure-storage-blob
- python39Packages.azure-storage-common
- python39Packages.azure-storage-file
- python39Packages.azure-storage-file-share
- python39Packages.azure-storage-queue
- python39Packages.azure-synapse-accesscontrol
- python39Packages.azure-synapse-artifacts
- python39Packages.azure-synapse-spark
- python39Packages.uamqp

  35 suggestions:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-storage/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-maps/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-common/default.nix:33:0:
```
   |
33 |     description = "This is the Microsoft Azure common code";
   | ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-maps/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-dns/default.nix:36:0:
```
   |
36 |     description = "This is the Microsoft Azure DNS Management Client Library";
   | ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-storage/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-servicefabricmanagedclusters/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-storage-blob/default.nix:33:0:
```
   |
33 |     description = "Client library for Microsoft Azure Storage services containing the blob service APIs";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/uamqp/default.nix:57:0:
```
   |
57 |     description = "An AMQP 1.0 client library for Python";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-containerservice/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Container Service Management Client Library";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-storage/default.nix:32:0:
```
   |
32 |     description = "Microsoft Azure SDK for Python";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.001s’
Near pkgs/development/python-modules/azure-mgmt-synapse/default.nix:29:0:
```
   |
29 |     description = "Azure python SDK";
   | ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-keyvault/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: unused-argument

Unused argument: `futures`.
Near pkgs/development/python-modules/azure-storage-file-share/default.nix:10:3:
```
   |
10 | , futures ? null
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-compute/default.nix:29:0:
```
   |
29 |     description = "This is the Microsoft Azure Compute Management Client Library";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-datamigration/default.nix:38:0:
```
   |
38 |     description = "This is the Microsoft Azure Data Migration Client Library";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-hanaonazure/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure SAP Hana on Azure Management Client Library";
   | ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-datamigration/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/azure-synapse-artifacts/default.nix:26:0:
```
   |
26 |     description = "Microsoft Azure Synapse Artifacts Client Library for Python";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/uamqp/default.nix:27:5:
```
   |
27 |     (fetchpatch {
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'cryptography>=2.3.1,<3.0.0' doesn't match anything in file 'setup.py'
Near pkgs/tools/admin/azure-cli/default.nix:259:0:
```
    |
259 |     description = "Next generation multi-platform command line experience for Azure";
    | ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-dns/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-datalake-store/default.nix:34:0:
```
   |
34 |     description = "This project is the Python filesystem library for Azure Data Lake Store";
   | ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-loganalytics/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-servicefabric/default.nix:27:0:
```
   |
27 |     description = "This project provides a client library in Python that makes it easy to consume Microsoft Azure Storage services";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-cosmosdb/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Cosmos DB Management Client Library";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-loganalytics/default.nix:37:0:
```
   |
37 |     description = "This is the Microsoft Azure Log Analytics Management Client Library";
   | ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-keyvault/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-dns/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/azure-mgmt-loganalytics/default.nix:4:3:
```
  |
4 | , python
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-cdn/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure CDN Management Client Library";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-maps/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Maps Client Library";
   | ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/azure-mgmt-servicefabricmanagedclusters/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-servicefabricmanagedclusters/default.nix:35:0:
```
   |
35 |     description = "This is the Microsoft Azure Service Fabric Cluster Management Client Library";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/azure-mgmt-keyvault/default.nix:37:0:
```
   |
37 |     description = "This is the Microsoft Azure Key Vault Management Client Library";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
