From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.transformers: 4.4.2 -> 4.12.2
Date: Tue, 02 Nov 2021 18:45:32 +0000
Message-ID: <144269.r795797032@nixpkgs.nixlore.dev>
In-Reply-To: <144269@nixpkgs.nixlore.dev>
References: <144269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144269#pullrequestreview-795797032
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like this breaks `spacy-transformers`, do you mind patching the version range.

```
https://github.com/NixOS/nixpkgs/pull/144269

2 packages failed to build:
python38Packages.spacy-transformers python39Packages.spacy-transformers

8 packages built:
python38Packages.datasets python38Packages.huggingface-hub python38Packages.tokenizers python38Packages.transformers python39Packages.datasets python39Packages.huggingface-hub python39Packages.tokenizers python39Packages.transformers
```
