From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] break-time: init at 0.1.1
Date: Mon, 20 Jul 2020 00:06:20 +0000
Message-ID: <93476.rc456973183@nixpkgs.nixlore.dev>
In-Reply-To: <93476.rc456921902@nixpkgs.nixlore.dev>
References: <93476@nixpkgs.nixlore.dev> <93476.rc456921902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93476#discussion_r456973183
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/break-time/default.nix b/pkgs/applications/misc/break-time/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  buildInputs = [
> +    glib
> +    gtk3
> +    openssl
> +  ];
> +
> +  cargoSha256 = "0brmgrxhspcpcarm4lvnl95dw2n96r20w736giv18xcg7d5jmgca";

Thanks for the review.  I changed the location of `cargoSha256` immediately under `src` in f1d3856.
