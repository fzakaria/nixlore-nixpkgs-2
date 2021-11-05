From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc32c: fix tests on darwin
Date: Fri, 05 Nov 2021 01:42:25 +0000
Message-ID: <144683.r798434916@nixpkgs.nixlore.dev>
In-Reply-To: <144683@nixpkgs.nixlore.dev>
References: <144683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144683#pullrequestreview-798434916
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 144683` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.spacy-transformers
- python39Packages.spacy-transformers

  6 packages failed to build:

- python38Packages.pathy
- python38Packages.spacy
- python38Packages.textacy
- python39Packages.pathy
- python39Packages.spacy
- python39Packages.textacy

  18 packages built:

- dvc-with-remotes
- python38Packages.gcsfs
- python38Packages.gensim
- python38Packages.google-cloud-automl
- python38Packages.google-cloud-bigquery
- python38Packages.google-cloud-storage
- python38Packages.google-crc32c
- python38Packages.google-resumable-media
- python38Packages.smart-open
- python39Packages.gcsfs
- python39Packages.gensim
- python39Packages.google-cloud-automl
- python39Packages.google-cloud-bigquery
- python39Packages.google-cloud-storage
- python39Packages.google-crc32c
- python39Packages.google-resumable-media
- python39Packages.smart-open
- snakemake

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
