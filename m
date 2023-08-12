From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nltkModels: init punkt at 3.8.1
Date: Sat, 12 Aug 2023 08:22:27 +0000
Message-ID: <248675.c1675786697@nixpkgs.nixlore.dev>
In-Reply-To: <248675@nixpkgs.nixlore.dev>
References: <248675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248675#issuecomment-1675786697
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good.

> those aren't python-modules, so wondering where to put them really.

Perhaps it would be better to place it to `pkgs/data/machine-learning/`, `pkgs/data/misc/` or `pkgs/data/text/`.
There is another example of mecab, `pkgs/tools/text/`.

> the urls don't have version, I'm not sure those models are even versioned. I've added nltk.version in there but I don't like it.

I found this repo. How about packaging it as `nltk-data`?
https://github.com/nltk/nltk_data

Arch and conda-forge are also packaging it as `nltk-data`.
https://repology.org/project/nltk-data/versions
https://github.com/conda-forge/nltk_data-feedstock
