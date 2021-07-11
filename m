From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infracost: improvements
Date: Sun, 11 Jul 2021 13:59:36 +0000
Message-ID: <129935.rc667486192@nixpkgs.nixlore.dev>
In-Reply-To: <129935.rc667483328@nixpkgs.nixlore.dev>
References: <129935@nixpkgs.nixlore.dev> <129935.rc667483328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129935#discussion_r667486192
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/infracost/default.nix b/pkgs/tools/misc/infracost/default.nix
> @@ -10,15 +10,56 @@ buildGoModule rec {
> [...]
> -    homepage = "https://github.com/infracost/infracost";
> +    longDescription = ''
> +      Infracost shows hourly and monthly cost estimates for a Terraform project.
> +      This helps developers, DevOps et al. quickly see the cost breakdown and
> +      compare different deployment options upfront.
> +    '';
>      license = [ licenses.asl20 ];
>      maintainers = [ maintainers.davegallant ];

Ahh i thought i commit amend and forcepushed..
Ill fix this when i get back
