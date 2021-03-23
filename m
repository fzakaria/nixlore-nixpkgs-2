From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.python-awair: 0.2.1 -> 0.2.2
Date: Tue, 23 Mar 2021 01:16:43 +0000
Message-ID: <114579.c804511159@nixpkgs.nixlore.dev>
In-Reply-To: <114579@nixpkgs.nixlore.dev>
References: <114579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114579#issuecomment-804511159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114579` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build and are new build failures:

- python37Packages.nvchecker: log was empty
- python37Packages.pubnub: log was empty
- python37Packages.pubnubsub-handler: log was empty
- python37Packages.python-awair: log was empty
- python37Packages.qiskit: log was empty
- python37Packages.qiskit-ibmq-provider: log was empty

53 packages built:

- azure-cli
- buku
- http-prompt
- httpie
- lexicon
- nvchecker (python38Packages.nvchecker)
- papis (python38Packages.papis)
- python37Packages.duecredit
- python37Packages.flask-limiter
- python37Packages.habanero
- python37Packages.httpbin
- python37Packages.johnnycanencrypt
- python37Packages.knack
- python37Packages.papis
- python37Packages.pymemcache
- python37Packages.pytest-httpbin
- python37Packages.pytest-vcr
- python37Packages.tumpa
- python37Packages.vcrpy
- python38Packages.duecredit
- python38Packages.flask-limiter
- python38Packages.habanero
- python38Packages.httpbin
- python38Packages.johnnycanencrypt
- python38Packages.knack
- python38Packages.pubnub
- python38Packages.pubnubsub-handler
- python38Packages.pymemcache
- python38Packages.pytest-httpbin
- python38Packages.pytest-vcr
- python38Packages.python-awair
- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider
- python38Packages.tumpa
- python38Packages.vcrpy
- python39Packages.duecredit
- python39Packages.flask-limiter
- python39Packages.habanero
- python39Packages.httpbin
- python39Packages.johnnycanencrypt
- python39Packages.knack
- python39Packages.nvchecker
- python39Packages.papis
- python39Packages.pubnub
- python39Packages.pubnubsub-handler
- python39Packages.pymemcache
- python39Packages.pytest-httpbin
- python39Packages.pytest-vcr
- python39Packages.python-awair
- python39Packages.qiskit
- python39Packages.qiskit-ibmq-provider
- python39Packages.tumpa
- python39Packages.vcrpy

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

azure-cli:

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'cryptography>=2.3.1,<3.0.0' doesn't match anything in file 'setup.py'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
