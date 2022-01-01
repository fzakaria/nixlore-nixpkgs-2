From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: remove archived providers
Date: Sat, 01 Jan 2022 20:27:22 +0000
Message-ID: <153015.rc777136128@nixpkgs.nixlore.dev>
In-Reply-To: <153015.rc777120327@nixpkgs.nixlore.dev>
References: <153015@nixpkgs.nixlore.dev> <153015.rc777120327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153015#discussion_r777136128
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -52,14 +52,43 @@ let
> [...]
> +    profitbricks = archived; # added 2022/01
> +    pureport = archived; # added 2022/01
> +    rancher = archived; # added 2022/01
> +    rightscale = archived; # added 2022/01
> +    runscope = archived; # added 2022/01
> +    softlayer = archived; # added 2022/01
> +    telefonicaopencloud = archived; # added 2022/01
> +    terraform = archived; # added 2022/01

It's archived with no commits since 2018. 

> This repository contains a separated version of the terraform provider that can be used with 0.10.x releases of Terraform Core.
>
> Prior to 0.10, and from 0.11 onwards, this provider is an integrated part of Terraform Core and not packaged as a provider plugin.

Do you still want to keep it?
