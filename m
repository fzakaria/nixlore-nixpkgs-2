From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: 9.1.0 -> 9.1.1
Date: Sat, 10 Dec 2022 18:53:33 +0000
Message-ID: <204148.c1345361442@nixpkgs.nixlore.dev>
In-Reply-To: <204148@nixpkgs.nixlore.dev>
References: <204148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204148#issuecomment-1345361442
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle , thanks for replying.
I am happy to add tests in new PR. But I like having separate `tests.nix` file more even if it contains only one small test for now, but can be extended later. I am interested in adding more integration tests for geospatial packages.

Using `callPackage ./tests.nix` in `passthru.tests` looks like recommended approach by [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#ssec-package-tests-writing). What do you think ?
