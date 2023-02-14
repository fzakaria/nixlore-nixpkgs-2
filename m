From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.catboost: 1.0.5 -> 1.1.1, use ya.make
Date: Tue, 14 Feb 2023 04:11:25 +0000
Message-ID: <208317.c1429088772@nixpkgs.nixlore.dev>
In-Reply-To: <208317@nixpkgs.nixlore.dev>
References: <208317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208317#issuecomment-1429088772
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we update to build that covers all of catboost's binaries, including CLI, R, Java prediction, and Scala? The binaries are not shared between them, but the source code and [build process is](https://github.com/catboost/catboost/blob/master/ci/build_all_nix_ya.sh). What's the standard strategy in nix for libraries that are set up like this? Would the package stay in python-modules? R packages, for example, can be set up anywhere - see [xgboost](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/xgboost/default.nix#L3). @PlushBeaver @mweinelt @dotlambda
