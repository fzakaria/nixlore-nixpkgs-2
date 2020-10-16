From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trio: 0.16.0 -> 0.17.0
Date: Fri, 16 Oct 2020 22:17:38 +0000
Message-ID: <100762.c710677754@nixpkgs.nixlore.dev>
In-Reply-To: <100762@nixpkgs.nixlore.dev>
References: <100762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100762#issuecomment-710677754
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/2akp7s5wpnqyn81vfw1v8b58jq9d0kl1-python3.7-snowflake-connector-python-2.3.2.drv' failed with exit code 1; last 10 log lines:
  Executing pipInstallPhase
  /build/snowflake-connector-python-2.3.2/dist /build/snowflake-connector-python-2.3.2
  Processing ./snowflake_connector_python-2.3.2-py3-none-any.whl
  Requirement already satisfied: azure-common<2.0.0 in /nix/store/m518i1732v5v72gl8fvlsvg7rdnj3cgl-python3.7-azure-common-1.1.25/lib/python3.7/site-packages (from snowflake-connector-python==2.3.2) (1.1.25)
  Requirement already satisfied: azure-storage-blob<13.0.0,>=12.0.0; python_version >= "3.5.2" in /nix/store/hlgr8j2wzmwf6689gmbkiqhadxmsdsjn-python3.7-azure-storage-blob-12.5.0/lib/python3.7/site-packages (from snowflake-connector-python==2.3.2) (12.5.0)
  Requirement already satisfied: oscrypto<2.0.0 in /nix/store/q7kwlmhbp6h28bzdly1m3q828vsif10n-python3.7-oscrypto-1.1.1/lib/python3.7/site-packages (from snowflake-connector-python==2.3.2) (1.1.1)
  Requirement already satisfied: cryptography in /nix/store/zlvld5y1mxjq9lab2q2fznscc2slrgjj-python3.7-cryptography-3.1.1/lib/python3.7/site-packages (from snowflake-connector-python==2.3.2) (3.1.1)
  Requirement already satisfied: certifi<2021.0.0 in /nix/store/bladf6s89al6mpzwd6cr59l3kzldzgv6-python3.7-certifi-2020.6.20/lib/python3.7/site-packages (from snowflake-connector-python==2.3.2) (2020.6.20)
  ERROR: Could not find a version that satisfies the requirement boto3<1.15,>=1.4.4 (from snowflake-connector-python==2.3.2) (from versions: none)
  ERROR: No matching distribution found for boto3<1.15,>=1.4.4 (from snowflake-connector-python==2.3.2)
cannot build derivation '/nix/store/3kqa17gbb01ykbm5k3nkwnq5lradiml3-python3.7-snowflake-sqlalchemy-1.2.3.drv': 1 dependencies couldn't be built
builder for '/nix/store/ixbr84yi2q9pylm9wa8bmy5s55al3gwx-python3.8-snowflake-connector-python-2.3.2.drv' failed with exit code 1; last 10 log lines:
  Executing pipInstallPhase
  /build/snowflake-connector-python-2.3.2/dist /build/snowflake-connector-python-2.3.2
  Processing ./snowflake_connector_python-2.3.2-py3-none-any.whl
  Requirement already satisfied: requests in /nix/store/y63ix8qlf3x877fb3hil8iv3jqpg28qc-python3.8-requests-2.24.0/lib/python3.8/site-packages (from snowflake-connector-python==2.3.2) (2.24.0)
  Requirement already satisfied: idna in /nix/store/x68xfvlj9f7fkjifjvjpxffc2sqvpbcm-python3.8-idna-2.10/lib/python3.8/site-packages (from snowflake-connector-python==2.3.2) (2.10)
  Requirement already satisfied: cffi<1.15,>=1.9 in /nix/store/fp7c9mn1r3aiq0ryriydzgnjf1va7sqs-python3.8-cffi-1.14.2/lib/python3.8/site-packages (from snowflake-connector-python==2.3.2) (1.14.2)
  Requirement already satisfied: pyOpenSSL<21.0.0,>=16.2.0 in /nix/store/3idinpp96q79m7y90zk5kmf3mhmg4dxf-python3.8-pyOpenSSL-19.1.0/lib/python3.8/site-packages (from snowflake-connector-python==2.3.2) (19.1.0)
  Requirement already satisfied: azure-common<2.0.0 in /nix/store/n2zxf8zsgll21972bb2ks1xwczqhvldn-python3.8-azure-common-1.1.25/lib/python3.8/site-packages (from snowflake-connector-python==2.3.2) (1.1.25)
  ERROR: Could not find a version that satisfies the requirement boto3<1.15,>=1.4.4 (from snowflake-connector-python==2.3.2) (from versions: none)
  ERROR: No matching distribution found for boto3<1.15,>=1.4.4 (from snowflake-connector-python==2.3.2)
cannot build derivation '/nix/store/2yq8brvz2h1dnmqj6is2c9s9lv616p1c-python3.8-snowflake-sqlalchemy-1.2.3.drv': 1 dependencies couldn't be built
```
