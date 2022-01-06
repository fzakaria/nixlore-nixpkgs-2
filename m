From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.google-cloud-storage: 1.43.0 -> 1.44.0
Date: Thu, 06 Jan 2022 18:05:08 +0000
Message-ID: <153682.r845909229@nixpkgs.nixlore.dev>
In-Reply-To: <153682@nixpkgs.nixlore.dev>
References: <153682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153682#pullrequestreview-845909229
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/153682

6 packages failed to build:
python38Packages.spacy python38Packages.spacy-transformers python38Packages.textacy python39Packages.spacy python39Packages.spacy-transformers python39Packages.textacy

16 packages built:
dvc-with-remotes python38Packages.gcsfs python38Packages.gensim python38Packages.google-cloud-automl python38Packages.google-cloud-bigquery python38Packages.google-cloud-storage python38Packages.pathy python38Packages.smart-open python39Packages.gcsfs python39Packages.gensim python39Packages.google-cloud-automl python39Packages.google-cloud-bigquery python39Packages.google-cloud-storage python39Packages.pathy python39Packages.smart-open snakemake
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
