From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: remove reference to warp
Date: Tue, 07 Mar 2023 19:45:02 +0000
Message-ID: <219931.rc1128475803@nixpkgs.nixlore.dev>
In-Reply-To: <219931.rc1127622204@nixpkgs.nixlore.dev>
References: <219931@nixpkgs.nixlore.dev> <219931.rc1127622204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219931#discussion_r1128475803
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pandoc/default.nix b/pkgs/development/tools/pandoc/default.nix
> @@ -13,6 +13,9 @@ in
>        remove-references-to \
>          -t ${haskellPackages.pandoc-types} \
>          $out/bin/pandoc
> +      remove-references-to \
> +        -t ${haskellPackages.warp} \
> +        $out/bin/pandoc

And there is already a comment at line 25 that explains everything.
