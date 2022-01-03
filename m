From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.checkly: init at 1.3.0
Date: Mon, 03 Jan 2022 14:42:53 +0000
Message-ID: <153336.rc777516438@nixpkgs.nixlore.dev>
In-Reply-To: <153336.patch.eb11dc8a13de@nixpkgs.nixlore.dev>
References: <153336@nixpkgs.nixlore.dev> <153336.patch.eb11dc8a13de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153336#discussion_r777516438
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -52,7 +52,7 @@ let
>    automated-providers = lib.mapAttrs (_: attrs: mkProvider attrs) list;
>  
>    # These are the providers that don't fall in line with the default model
> -  special-providers = let archived = throw "the provider has been archived by upsteam"; in {
> +  special-providers = let archived = throw "the provider has been archived by upstream"; in {

Oops, thanks.
