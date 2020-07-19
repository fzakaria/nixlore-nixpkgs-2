From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] break-time: init at 0.1.1
Date: Sun, 19 Jul 2020 15:26:41 +0000
Message-ID: <93476.rc456921902@nixpkgs.nixlore.dev>
In-Reply-To: <93476.patch.f1d3856fa393@nixpkgs.nixlore.dev>
References: <93476@nixpkgs.nixlore.dev> <93476.patch.f1d3856fa393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93476#discussion_r456921902
X-GitHub-Login: danieldk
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

Seems to be more customary to put `cargoSha256` immediately after `src`.
