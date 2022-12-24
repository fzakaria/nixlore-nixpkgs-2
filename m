From: "trivialfis" <trivialfis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added option to build xgboost with FederatedML
Date: Sat, 24 Dec 2022 19:41:02 +0000
Message-ID: <206944.c1364576197@nixpkgs.nixlore.dev>
In-Reply-To: <206944@nixpkgs.nixlore.dev>
References: <206944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206944#issuecomment-1364576197
X-GitHub-Login: trivialfis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the module is still under development and is not production ready. It's in the pypi build for easier testing for the public.

As for the `--exclude-libs`, it's only used to avoid some weird slowdown in docker environment due to excessive runtime c++ symbol resolution.
