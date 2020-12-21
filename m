From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-trio: 0.6.0 -> 0.7.0
Date: Mon, 21 Dec 2020 17:39:14 +0000
Message-ID: <100977.c749103711@nixpkgs.nixlore.dev>
In-Reply-To: <100977@nixpkgs.nixlore.dev>
References: <100977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100977#issuecomment-749103711
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 100977` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- datasette (python38Packages.datasette)
- google-music-scripts
- python37Packages.datasette
- python37Packages.google-music
- python37Packages.snowflake-connector-python
- python37Packages.snowflake-sqlalchemy
- python38Packages.google-music
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy

  52 packages built:

- azure-cli
- dvc-with-remotes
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
- python38Packages.httpx
- python38Packages.pytest-trio
```
  ERROR: Could not find a version that satisfies the requirement urllib3<1.26.0,>=1.20 (from snowflake-connector-python)
  ERROR: No matching distribution found for urllib3<1.26.0,>=1.20
cannot build derivation '/nix/store/0hwnqv0gsn10nkkgiqfzcnchkcr5lbb3-python3.7-snowflake-sqlalchemy-1.2.4.drv': 1 dependencies couldn't be built
```
