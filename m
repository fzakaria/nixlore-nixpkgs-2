From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jless: 0.7.2 -> 0.8.0
Date: Thu, 10 Mar 2022 11:53:30 +0000
Message-ID: <163550.rc823639595@nixpkgs.nixlore.dev>
In-Reply-To: <163550.patch.24ed50d115b1@nixpkgs.nixlore.dev>
References: <163550@nixpkgs.nixlore.dev> <163550.patch.24ed50d115b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163550#discussion_r823639595
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jless/default.nix b/pkgs/development/tools/jless/default.nix
> @@ -1,21 +1,27 @@
> [...]
> -    sha256 = "sha256-IK+EllkctdhIYuzj7eLjadxKoutICPeSXAjLMFiRjmo=";
> +    sha256 = "sha256-NB/s29M46mVhTsJWFYnBgJjSjUVbfdmuz69VdpVuR7c=";
>    };
>  
> -  cargoSha256 = "sha256-CAyKWwtMq5UOODVRrpVHrhlep2wqG434dMGeYV2FSZY=";
> +  cargoSha256 = "sha256-cPj9cTRhWK/YU8Cae63p4Vm5ohB1IfGL5fu7yyFGSXA=";
> +
> +  nativeBuildInputs = lib.optionals stdenv.isLinux [ python3 ];

I don't see why python3 would be needed at build time for jless? Can you explain why you needed to add this?
