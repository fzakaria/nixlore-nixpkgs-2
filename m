From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchpatch: add `relative`
Date: Thu, 24 Mar 2022 16:31:14 +0000
Message-ID: <165327.r920551528@nixpkgs.nixlore.dev>
In-Reply-To: <165327@nixpkgs.nixlore.dev>
References: <165327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165327#pullrequestreview-920551528
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add tests in `tests.fetchpatch` aka `pkgs/build-support/fetchpatch/tests.nix`.

Testing fixed-output derivations is tricky without `invalidateFetcherByDrvHash`, because successes are cached, so we really need those test cases.
