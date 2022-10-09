From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Sun, 09 Oct 2022 18:15:05 +0000
Message-ID: <192548.rc990821139@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc990201233@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc990201233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r990821139
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -23,27 +24,28 @@ let
> [...]
>      "atlasrep"
> -    "autpgrp-*"
> -    "alnuth-*"
> -    "crisp-*"
> -    "ctbllib-*"
> -    "FactInt-*"
> +    "autpgrp"
> +    "alnuth"

I was not, thanks for mentioning it! I will add pari as a dependency.
