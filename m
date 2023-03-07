From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide_15: init at 15.0.0
Date: Tue, 07 Mar 2023 15:56:54 +0000
Message-ID: <219965.c1458412649@nixpkgs.nixlore.dev>
In-Reply-To: <219965@nixpkgs.nixlore.dev>
References: <219965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219965#issuecomment-1458412649
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better to have just another target within the same derivation.

One example: [https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/compilers/sbcl/bootstrap.nix#L78](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/compilers/sbcl/bootstrap.nix#L78)
