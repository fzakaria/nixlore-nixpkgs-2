From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.catboost: 1.0.5 -> 1.1.1, use ya.make
Date: Sat, 28 Jan 2023 18:43:20 +0000
Message-ID: <208317.c1407461318@nixpkgs.nixlore.dev>
In-Reply-To: <208317@nixpkgs.nixlore.dev>
References: <208317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208317#issuecomment-1407461318
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this PR build catboost's [CLI version](https://catboost.ai/en/docs/installation/cli-installation-local-copy-installation), too? The is also an R library, which has a custom build that isn't in CRAN. If all three share the same binary shared object, could catboost be split into a library and package interfaces, similarly to how xbgoost is built in nixpkgs([library](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/xgboost/default.nix) and [python package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/xgboost/default.nix))
