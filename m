From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kord: 0.4.2 -> 0.5.16
Date: Wed, 03 May 2023 15:51:52 +0000
Message-ID: <229516.c1533286162@nixpkgs.nixlore.dev>
In-Reply-To: <229516@nixpkgs.nixlore.dev>
References: <229516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229516#issuecomment-1533286162
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build:

https://cache.nixos.org/iwb87gc2zasxdsg86v3r4mh9h13vj1q8.narinfo
https://nix-community.cachix.org/iwb87gc2zasxdsg86v3r4mh9h13vj1q8.narinfo
https://tum-dse.cachix.org/iwb87gc2zasxdsg86v3r4mh9h13vj1q8.narinfo
https://cache.nixos.org/040hzmkqh8mawlwbd27blkc3cr4k8sn2.narinfo
https://nix-community.cachix.org/040hzmkqh8mawlwbd27blkc3cr4k8sn2.narinfo
https://tum-dse.cachix.org/040hzmkqh8mawlwbd27blkc3cr4k8sn2.narinfo
unpacking sources
unpacking source archive /nix/store/iwb87gc2zasxdsg86v3r4mh9h13vj1q8-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
source = "git+https://github.com/bincode-org/bincode.git#6791311a98b059a540da2ef70fdafb41a7f54760"

ERROR: The Cargo.lock contains git dependencies

This is currently not supported in the fixed-output derivation fetcher.
Use cargoLock.lockFile / importCargoLock instead.
