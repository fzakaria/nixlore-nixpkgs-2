From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octofetch: 0.3.1 -> 0.3.3
Date: Wed, 10 Nov 2021 09:43:59 +0000
Message-ID: <145313.rc746416581@nixpkgs.nixlore.dev>
In-Reply-To: <145313.patch.76b697b7b679@nixpkgs.nixlore.dev>
References: <145313@nixpkgs.nixlore.dev> <145313.patch.76b697b7b679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145313#discussion_r746416581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/octofetch/default.nix b/pkgs/tools/misc/octofetch/default.nix
> @@ -7,19 +7,18 @@
> [...]
> +    sha256 = "sha256-/AXE1e02NfxQzJZd0QX6gJDjmFFmuUTOndulZElgIMI=";
>    };
>  
> -  cargoSha256 = "sha256-Gzemm5HY6YwlxesQlil6R+34OtAeU2k7f/9+Lll3i8k=";
> +  cargoSha256 = "sha256:1ddyzbpsiy54r13nb9yrm64cbbifixnhkskwg5fvhhzj4ri4ks4a";
>  
>    nativeBuildInputs = [ pkg-config ];
> -

This empty line should stay.
