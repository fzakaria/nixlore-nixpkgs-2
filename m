From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.httplib2: disable failing test
Date: Fri, 11 Mar 2022 22:11:29 +0000
Message-ID: <163703.c1065579086@nixpkgs.nixlore.dev>
In-Reply-To: <163703@nixpkgs.nixlore.dev>
References: <163703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163703#issuecomment-1065579086
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer (or others), this build failure was fixed in #162257, along with the build failure for `python3Packages.dnspython` fixed in #161740 (both of which targeted `staging`) have resulted in those two packages being some of the most problematic dependencies right now for `darwin` users (see `nix-review-tools` reports for [`nixpkgs:trunk`](https://malob.github.io/nix-review-tools-reports/nixpkgs:trunk/nixpkgs_trunk_1748225.html) and [`nixpkgs:nixpkgs-unstable-aarch64-darwin`](https://malob.github.io/nix-review-tools-reports/nixpkgs:nixpkgs-unstable-aarch64-darwin/nixpkgs_nixpkgs-unstable-aarch64-darwin_1748256.html)) .

Do you have a sense for when those might hit `master`? If it's gonna be a while, could those fixes be moved over to `master` sooner than that? (Sorry if that's a noob question, I don't have much experience with the staging workflow.)
