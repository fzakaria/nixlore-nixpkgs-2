From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-storage: disable upload tests
Date: Thu, 10 Feb 2022 18:43:47 +0000
Message-ID: <159001.c1035322380@nixpkgs.nixlore.dev>
In-Reply-To: <159001@nixpkgs.nixlore.dev>
References: <159001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159001#issuecomment-1035322380
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
https://github.com/NixOS/nixpkgs/pull/159001

2 packages marked as broken and skipped:
python310Packages.smart_open python39Packages.smart_open

8 packages failed to build:
dvc-with-remotes python310Packages.google-cloud-bigquery python310Packages.spacy python310Packages.textacy python39Packages.google-cloud-bigquery python39Packages.spacy python39Packages.spacy-transformers python39Packages.textacy

13 packages built:
python310Packages.gcsfs python310Packages.gensim python310Packages.google-cloud-automl python310Packages.google-cloud-storage python310Packages.pathy python310Packages.smart-open python39Packages.gcsfs python39Packages.gensim python39Packages.google-cloud-automl python39Packages.google-cloud-storage python39Packages.pathy python39Packages.smart-open snakemake
```

my other fixup PRs sould be tackling the rest of this
