From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-trio: 0.6.0 -> 0.7.0
Date: Fri, 27 Nov 2020 09:36:19 +0000
Message-ID: <100977.c734741197@nixpkgs.nixlore.dev>
In-Reply-To: <100977@nixpkgs.nixlore.dev>
References: <100977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100977#issuecomment-734741197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 100977` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python37Packages.snowflake-connector-python
- python37Packages.snowflake-sqlalchemy
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy

  57 packages built:

- azure-cli
- datasette (python38Packages.datasette)
- dvc-with-remotes
- google-music-scripts
- python37Packages.asgi-csrf
- python37Packages.azure-appconfiguration
- python37Packages.azure-core
- python37Packages.azure-identity
- python37Packages.azure-keyvault
- python37Packages.azure-keyvault-administration
- python37Packages.azure-keyvault-certificates
- python37Packages.azure-keyvault-keys
- python37Packages.azure-keyvault-secrets
- python37Packages.azure-mgmt-appconfiguration
- python37Packages.azure-mgmt-compute
- python37Packages.azure-mgmt-core
- python37Packages.azure-mgmt-eventhub
- python37Packages.azure-mgmt-keyvault
- python37Packages.azure-mgmt-monitor
- python37Packages.azure-mgmt-network
- python37Packages.azure-mgmt-resource
- python37Packages.azure-mgmt-storage
- python37Packages.azure-multiapi-storage
- python37Packages.azure-storage-blob
- python37Packages.azure-storage-file-share
- python37Packages.azure-synapse-accesscontrol
- python37Packages.azure-synapse-spark
- python37Packages.datasette
- python37Packages.google-music
- python37Packages.httpx
- python37Packages.pytest-trio
- python38Packages.asgi-csrf
- python38Packages.azure-appconfiguration
- python38Packages.azure-core
- python38Packages.azure-keyvault
- python38Packages.azure-keyvault-administration
- python38Packages.azure-keyvault-certificates
- python38Packages.azure-keyvault-keys
- python38Packages.azure-keyvault-secrets
- python38Packages.azure-mgmt-appconfiguration
- python38Packages.azure-mgmt-compute
- python38Packages.azure-mgmt-core
- python38Packages.azure-mgmt-eventhub
- python38Packages.azure-mgmt-keyvault
- python38Packages.azure-mgmt-monitor
- python38Packages.azure-mgmt-network
- python38Packages.azure-mgmt-resource
- python38Packages.azure-mgmt-storage
- python38Packages.azure-multiapi-storage
- python38Packages.azure-storage-blob
- python38Packages.azure-storage-file-share
- python38Packages.azure-synapse-accesscontrol
- python38Packages.azure-synapse-spark
- python38Packages.brother
- python38Packages.google-music
- python38Packages.httpx
- python38Packages.pytest-trio

Build failures are unrelated
```
  ERROR: Could not find a version that satisfies the requirement boto3<1.16,>=1.4.4 (from snowflake-connector-python==2.3.6) (from versions: none)                                            ERROR: No matching distribution found for boto3<1.16,>=1.4.4 (from snowflake-connector-python==2.3.6)
```
