From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Wed, 20 Jul 2022 21:51:22 +0000
Message-ID: <182058.c1190797957@nixpkgs.nixlore.dev>
In-Reply-To: <182058@nixpkgs.nixlore.dev>
References: <182058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182058#issuecomment-1190797957
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-configuration `trunk` configuration I suspect it's a nix expression level collision where both `release.nix` and `all-packages.nix` define the same attribute name and it somehow gets merged incorrectly.
