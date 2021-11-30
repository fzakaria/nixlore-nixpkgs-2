From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-generate: 0.5.3 -> 0.11.0
Date: Tue, 30 Nov 2021 16:24:41 +0000
Message-ID: <148020.rc759449107@nixpkgs.nixlore.dev>
In-Reply-To: <148020.patch.6a9274c55f97@nixpkgs.nixlore.dev>
References: <148020@nixpkgs.nixlore.dev> <148020.patch.6a9274c55f97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148020#discussion_r759449107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-generate/default.nix b/pkgs/development/tools/rust/cargo-generate/default.nix
> @@ -2,19 +2,21 @@
> [...]
>    };
>  
> -  cargoSha256 = "sha256-/0pxEQFhovPRI4Knv5xq6+PHRuGN6+tF8CdK5X30LKI=";
> +  cargoSha256 = "sha256-1yTH5FvalzBD13FXh/X1jmZhVyWU3thrjNSsrHUfBNE=";
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> +  patches = [ ./0001-tests-integration-favorites-skip-github-lookup.patch ];

Can we use --skip instead https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/blockchains/openethereum/default.nix#L41 ?
