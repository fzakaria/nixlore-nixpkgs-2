From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Mon, 17 Oct 2022 07:38:14 +0000
Message-ID: <133537.rc996706765@nixpkgs.nixlore.dev>
In-Reply-To: <133537.patch.0d36fdc66bb4@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.patch.0d36fdc66bb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r996706765
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/samsung/4.01.17.nix b/pkgs/misc/cups/drivers/samsung/4.01.17.nix
> @@ -74,7 +74,12 @@ in stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  ppdFileCommands = [ "pstosecps" "pstospl" "rastertospl" ];
> +  ppdFileCommands = [
> +    "pstosecps"
> +    "pstospl"
> +    "pstosplc"
> +    "rastertospl"

Perhaps this commit could be merged with `samsung-unified-linux-driver (cups driver): use patch-ppd-files`.
