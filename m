From: "tenarchits" <tenarchits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of mercurial aborts with assertion failed (size_ < capacity_) in attr-set.hh
Date: Thu, 11 Feb 2021 20:30:11 +0000
Message-ID: <112465.c777769308@nixpkgs.nixlore.dev>
In-Reply-To: <112465@nixpkgs.nixlore.dev>
References: <112465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112465#issuecomment-777769308
X-GitHub-Login: tenarchits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to nixpkgs-20.09 solves the problem.
````
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(archit): `"nixpkgs-20.09pre245857.41fe9fd6277, nixpkgs-20.09-darwin-20.09-darwin"`
 - nixpkgs: `/Users/archit/.nix-defexpr/channels/nixpkgs`
````
