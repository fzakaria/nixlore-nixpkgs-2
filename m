From: "nixbitcoin" <nixbitcoin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrs: 0.8.10 -> 0.8.11
Date: Wed, 15 Sep 2021 10:35:06 +0000
Message-ID: <137647.c919902449@nixpkgs.nixlore.dev>
In-Reply-To: <137647@nixpkgs.nixlore.dev>
References: <137647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137647#issuecomment-919902449
X-GitHub-Login: nixbitcoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was consistently getting the `1cg64aj5gmkl7ddqhycdflmgk8k0kyasxgyayfdglg1wrm4k96z5` when running `nix-build` with a placeholder `cargoSha256`. After running `nix build .#electrs` to build as a flake I got the same `cargoSha256` as the CI. Now `nix-build` doesn't work. This is weird.

Note: The divergence stems from different file headers inside the `vendor.tar.gz` (`g=w` & `g=r`)
