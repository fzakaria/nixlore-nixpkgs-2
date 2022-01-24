From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib and pkgs.lib loose sync when trying to overlay lib
Date: Mon, 24 Jan 2022 14:19:17 +0000
Message-ID: <156312.c1020149167@nixpkgs.nixlore.dev>
In-Reply-To: <156312@nixpkgs.nixlore.dev>
References: <156312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156312#issuecomment-1020149167
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @ncfavier If we do make `nixosSystem` use the final lib, we can recommend `let lib = nixpkgs.lib.extend foo; in lib.nixosSystem`. Working with only one `lib` like that is perhaps easier.

Yes, that's exactly the use case I had in mind (see my [config](https://github.com/ncfavier/config/blob/main/flake.nix#L44) for example)
