From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyjson: use buildGoModule
Date: Wed, 08 Jun 2022 02:18:00 +0000
Message-ID: <176470.rc891854238@nixpkgs.nixlore.dev>
In-Reply-To: <176470.patch.e0f8de611640@nixpkgs.nixlore.dev>
References: <176470@nixpkgs.nixlore.dev> <176470.patch.e0f8de611640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176470#discussion_r891854238
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/easyjson/default.nix b/pkgs/development/tools/easyjson/default.nix
> @@ -1,21 +1,25 @@
> [...]
> +}:
>  
> -buildGoPackage rec {
> +buildGoModule rec {
>    pname = "easyjson";
>    version = "0.7.7";
> -  goPackagePath = "github.com/mailru/easyjson";
> -  goDeps = ./deps.nix;

Please make sure the unnecessary `deps.nix` files are removed.

I've open a PR for `easyjson` and `goa`: https://github.com/NixOS/nixpkgs/pull/176832
