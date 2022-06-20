From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Mon, 20 Jun 2022 14:20:54 +0000
Message-ID: <158486.c1160508549@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1160508549
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we default the package attribute to `singularity` to a package, or make it an alias? Should it link to `singularity-legacy`?

There's a package `udocker` in Nixpkgs that depends on singularity to "execute simple docker containers in user space without root privileges". Should we specify a package for it, or should it follows the default singularity package? (If the latter, `singularity =` should be put in `all-packages.nix` instead of `aliases.nix`.) (Cc: udocker maintainer @bzizou)
