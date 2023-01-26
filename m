From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blis: 0.9.1 -> 0.7.9
Date: Thu, 26 Jan 2023 21:59:07 +0000
Message-ID: <207070.c1405724935@nixpkgs.nixlore.dev>
In-Reply-To: <207070@nixpkgs.nixlore.dev>
References: <207070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207070#issuecomment-1405724935
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`blis` builds fine and lgtm, the other spacy packages still appear broken.

Result of `nixpkgs-review pr 207070` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python310Packages.spacy
- python310Packages.spacy-transformers
- python310Packages.textacy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  4 packages built:

- python310Packages.blis
- python310Packages.thinc
- python39Packages.blis
- python39Packages.thinc
