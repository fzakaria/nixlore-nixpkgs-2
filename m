From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {livesplit-core,redtimer}: init
Date: Mon, 30 Aug 2021 23:24:38 +0000
Message-ID: <135479.rc698872792@nixpkgs.nixlore.dev>
In-Reply-To: <135479.rc695776763@nixpkgs.nixlore.dev>
References: <135479@nixpkgs.nixlore.dev> <135479.rc695776763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135479#discussion_r698872792
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/livesplit-core/default.nix b/pkgs/development/libraries/livesplit-core/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "livesplit";
> +    repo = pname;
> +    rev = "6fb02347f0ec4db8fb4bd8e284f8a8bc71e15686";
> +    sha256 = "0279hmlcdpbd5g6x02vp8gq8zj8j37kzw6d5k892rp5fr4z5xkga";
> +  };
> +
> +  cargoPatches = [ ./Cargo.lock ];
> +  cargoSha256 = "1g3x9aaq108lnk1yvyhqkwyzwfxias12z2bkbi8s8qyk3z3vgg22";

What you've done here seems reasonable, given the complexity of packaging something that needs both ruby and rust locks.
