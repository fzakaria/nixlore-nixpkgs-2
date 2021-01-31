From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.GitPython: 3.1.11 -> 3.1.12
Date: Sun, 31 Jan 2021 21:35:29 +0000
Message-ID: <111491.c770454825@nixpkgs.nixlore.dev>
In-Reply-To: <111491@nixpkgs.nixlore.dev>
References: <111491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111491#issuecomment-770454825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111491` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- mlflow-server
- python37Packages.mlflow
- python38Packages.mlflow

40 packages built:

- agda-pkg
- apache-airflow (python37Packages.apache-airflow)
- checkov
- dvc
- dvc-with-remotes
- fdroidserver
- git-repo-updater
- git-up
- legit
- mathlibtools (python38Packages.mathlibtools)
- opentimestamps-client
- portmod
- python37Packages.GitPython
- python37Packages.bandit
- python37Packages.cccolutils
- python37Packages.git-sweep
- python37Packages.jupyterlab-git
- python37Packages.mathlibtools
- python37Packages.nbdime
- python37Packages.opentimestamps
- python37Packages.stytra
- python38Packages.GitPython
- python38Packages.bandit
- python38Packages.cccolutils
- python38Packages.git-sweep
- python38Packages.jupyterlab-git
- python38Packages.nbdime
- python38Packages.opentimestamps
- python38Packages.stytra
- python39Packages.GitPython
- python39Packages.bandit
- python39Packages.cccolutils
- python39Packages.git-sweep
- python39Packages.jupyterlab-git
- python39Packages.mathlibtools
- python39Packages.nbdime
- python39Packages.opentimestamps
- snakemake
- terraform-compliance
- trufflehog

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

apache-airflow:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'pendulum==1.4.4' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern 'jinja2>=2.10.1, <2.11.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

fdroidserver:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

git-repo-updater:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

legit:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.git-sweep:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.nbdime:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.git-sweep:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.nbdime:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.git-sweep:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.
