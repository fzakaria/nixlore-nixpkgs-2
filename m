From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: provide nixpkgs used to build nixos to modules
Date: Mon, 24 Apr 2023 11:43:35 +0000
Message-ID: <224471.c1519990933@nixpkgs.nixlore.dev>
In-Reply-To: <224471@nixpkgs.nixlore.dev>
References: <224471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224471#issuecomment-1519990933
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>a module argument that specifies the root of nixpkgs as a path

We already have `pkgs.path`, no?

Either way, providing a path does not provide the _metadata_ (commit hash, last modified, etc) that the flake input structure provides, which is what I did this for in the first place. I'd be happy to hear alternative approaches for that, but nothing is immediately obvious to me.
