From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.wasabi: 1.1.0 -> 1.1.1
Date: Sat, 28 Jan 2023 08:57:38 +0000
Message-ID: <212697.c1407344422@nixpkgs.nixlore.dev>
In-Reply-To: <212697@nixpkgs.nixlore.dev>
References: <212697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212697#issuecomment-1407344422
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`spacy{,-transformers}`, `thinc` and `textacy` are already broken, waiting for a downgrade of `blis` at #207070, otherwise lgtm

Result of `nixpkgs-review pr 212697` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- python310Packages.spacy
- python310Packages.spacy-transformers
- python310Packages.textacy
- python310Packages.thinc
- python311Packages.thinc

  3 packages built:

- python310Packages.spacy-loggers
- python310Packages.wasabi
- python311Packages.wasabi
