From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] azure-cli: 2.16.0 -> 2.17.0, bump azure python packages
Date: Thu, 31 Dec 2020 02:55:44 +0000
Message-ID: <107996.c752824845@nixpkgs.nixlore.dev>
In-Reply-To: <107996@nixpkgs.nixlore.dev>
References: <107996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107996#issuecomment-752824845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review. If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 107996` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

13 packages built:

- azure-cli
- python37Packages.azure-mgmt-cdn
- python37Packages.azure-mgmt-databoxedge
- python37Packages.azure-mgmt-loganalytics
- python37Packages.azure-mgmt-recoveryservices
- python37Packages.azure-synapse-artifacts
- python37Packages.azure-synapse-spark
- python38Packages.azure-mgmt-cdn
- python38Packages.azure-mgmt-databoxedge
- python38Packages.azure-mgmt-loganalytics
- python38Packages.azure-mgmt-recoveryservices
- python38Packages.azure-synapse-artifacts
- python38Packages.azure-synapse-spark

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.azure-synapse-artifacts.log:
Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.azure-synapse-spark.log:
Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.azure-synapse-artifacts.log:
Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.azure-synapse-spark.log:
Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
