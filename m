From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_latest: 13 -> 14
Date: Fri, 12 Aug 2022 20:56:44 +0000
Message-ID: <165701.c1213514526@nixpkgs.nixlore.dev>
In-Reply-To: <165701@nixpkgs.nixlore.dev>
References: <165701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165701#issuecomment-1213514526
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Flakebi What did you do to get that small list of packages to build w/ `nixpkgs-review`? I can only get the ~1200 packages to start building on my system :/

I patched my nixpkgs so that mesa uses `llvmPackages = llvmPackages_13` as a dependency instead of `llvmPackages_latest` in `pkgs/top-level/all-packages.nix`, then ran `nixpkgs-review wip`.
