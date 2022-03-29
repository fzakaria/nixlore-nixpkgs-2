From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.libcst: switch to pytestCheckHook, remove linters
Date: Tue, 29 Mar 2022 17:57:42 +0000
Message-ID: <166247.c1082202676@nixpkgs.nixlore.dev>
In-Reply-To: <166247@nixpkgs.nixlore.dev>
References: <166247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166247#issuecomment-1082202676
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that I can build the package. I also tried `nixpkgs-review` and most dependencies seem fine, but it didn’t test all of them.

`nixpkgs-review` output
```
1 package failed to build:
dvc-with-remotes

81 packages built:
home-assistant-component-tests.google_pubsub home-assistant-component-tests.nest python310Packages.flake8-bugbear python310Packages.gcsfs python310Packages.gensim python310Packages.google-cloud-asset python310Packages.google-cloud-automl python310Packages.google-cloud-bigquery python310Packages.google-cloud-bigquery-datatransfer python310Packages.google-cloud-bigtable python310Packages.google-cloud-container python310Packages.google-cloud-datacatalog python310Packages.google-cloud-dataproc python310Packages.google-cloud-datastore python310Packages.google-cloud-dlp python310Packages.google-cloud-error-reporting python310Packages.google-cloud-iam python310Packages.google-cloud-iot python310Packages.google-cloud-kms python310Packages.google-cloud-language python310Packages.google-cloud-monitoring python310Packages.google-cloud-os-config python310Packages.google-cloud-pubsub python310Packages.google-cloud-redis python310Packages.google-cloud-secret-manager python310Packages.google-cloud-securitycenter python310Packages.google-cloud-spanner python310Packages.google-cloud-speech python310Packages.google-cloud-storage python310Packages.google-cloud-tasks python310Packages.google-cloud-texttospeech python310Packages.google-cloud-translate python310Packages.google-cloud-vision python310Packages.google-cloud-websecurityscanner python310Packages.google-nest-sdm python310Packages.hypothesmith python310Packages.libcst python310Packages.pathy python310Packages.smart-open python39Packages.flake8-bugbear python39Packages.gcsfs python39Packages.gensim python39Packages.google-cloud-asset python39Packages.google-cloud-automl python39Packages.google-cloud-bigquery python39Packages.google-cloud-bigquery-datatransfer python39Packages.google-cloud-bigtable python39Packages.google-cloud-container python39Packages.google-cloud-datacatalog python39Packages.google-cloud-dataproc python39Packages.google-cloud-datastore python39Packages.google-cloud-dlp python39Packages.google-cloud-error-reporting python39Packages.google-cloud-iam python39Packages.google-cloud-iot python39Packages.google-cloud-kms python39Packages.google-cloud-language python39Packages.google-cloud-monitoring python39Packages.google-cloud-os-config python39Packages.google-cloud-pubsub python39Packages.google-cloud-redis python39Packages.google-cloud-secret-manager python39Packages.google-cloud-securitycenter python39Packages.google-cloud-spanner python39Packages.google-cloud-speech python39Packages.google-cloud-storage python39Packages.google-cloud-tasks python39Packages.google-cloud-texttospeech python39Packages.google-cloud-translate python39Packages.google-cloud-vision python39Packages.google-cloud-websecurityscanner python39Packages.google-nest-sdm python39Packages.hypothesmith python39Packages.libcst python39Packages.pathy python39Packages.smart-open python39Packages.spacy python39Packages.spacy-transformers python39Packages.textacy snakemake wal_e

error: Package ‘python3.9-python-nest-4.2.0’ in /home/ruud/.cache/nixpkgs-review/pr-166247-1/nixpkgs/pkgs/development/python-modules/python-nest/default.nix:38 has an unfree license (‘cc-by-nc-sa-40’), refusing to evaluate.
```
