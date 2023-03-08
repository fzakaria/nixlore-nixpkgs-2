From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: remove reference to warp
Date: Wed, 08 Mar 2023 07:33:14 +0000
Message-ID: <219931.rc1129060718@nixpkgs.nixlore.dev>
In-Reply-To: <219931.rc1127622204@nixpkgs.nixlore.dev>
References: <219931@nixpkgs.nixlore.dev> <219931.rc1127622204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219931#discussion_r1129060718
X-GitHub-Login: Atemu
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

Could you copy paste your reply 1:1 into a comment? Context like this helps a lot when someone needs to look at this again in the future.
