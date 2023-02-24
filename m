From: "jboynyc" <jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy_models.*: add Croatian, Korean, Finnish and Ukrainian language models
Date: Fri, 24 Feb 2023 14:11:10 +0000
Message-ID: <215176.c1443736806@nixpkgs.nixlore.dev>
In-Reply-To: <215176@nixpkgs.nixlore.dev>
References: <215176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215176#issuecomment-1443736806
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Switch `pymorphy3` from `fetchPypi` to `fetchFromGitHub` and run tests with pytest hook.
* Set `doCheck = false` for the pymorphy3-dict packages, which don't have any tests.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- python310Packages.pymorphy3
- python310Packages.pymorphy3-dicts-ru
- python310Packages.pymorphy3-dicts-uk
- python310Packages.spacy-transformers
- python311Packages.pymorphy3
- python311Packages.pymorphy3-dicts-ru
- python311Packages.pymorphy3-dicts-uk
