From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Wed, 06 Sep 2023 04:51:56 +0000
Message-ID: <225513.c1707653952@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1707653952
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively, we could come up with our own API that allows you to pass a map of artifact hash to Nix path, or something. That would have more structure, but it would be more difficult to match the full functionality of an Overrides.toml file, which can use artifact hash, or package UUID + artifact name, etc.

extending the depot is also needed. https://github.com/JuliaCN/Julia2Nix.jl/blob/main/nix/julia2nix/entrypoints/default.nix#L36

Furthermore, we should have an interface to patch the packages through `UUID/name of package`.

https://github.com/JuliaCN/Julia2Nix.jl/blob/main/nix/julia2nix/overlays/builder/depot.nix#L40
