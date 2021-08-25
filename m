From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: 0.10.3 -> unstable-2021-08-13
Date: Wed, 25 Aug 2021 22:40:31 +0000
Message-ID: <135659.c905923477@nixpkgs.nixlore.dev>
In-Reply-To: <135659@nixpkgs.nixlore.dev>
References: <135659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135659#issuecomment-905923477
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I note upstream runs their macos tests against python 3.6, and there appears to be a general issue with python 3.8+ multiprocessing on macos: https://github.com/pytest-dev/pytest-flask/issues/104#issuecomment-577908228
