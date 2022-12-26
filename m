From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-index: add module
Date: Mon, 26 Dec 2022 00:51:31 +0000
Message-ID: <207738.c1364770854@nixpkgs.nixlore.dev>
In-Reply-To: <207738@nixpkgs.nixlore.dev>
References: <207738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207738#issuecomment-1364770854
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @R-VdP I dont see where that project proposes a module that regenerate the database ? that project seems to wrap nix-index to use an existing cache. what if I want to have nix-index look at my private set of packages ?

Ah ok, no indeed, it generates the database for nixpkgs, that you can then use as a flake input.
