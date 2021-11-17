From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] follow up to pname+version switch
Date: Wed, 17 Nov 2021 00:28:15 +0000
Message-ID: <145744.rc750791159@nixpkgs.nixlore.dev>
In-Reply-To: <145744.rc748722975@nixpkgs.nixlore.dev>
References: <145744@nixpkgs.nixlore.dev> <145744.rc748722975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145744#discussion_r750791159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/iaca/3.0.nix b/pkgs/development/tools/iaca/3.0.nix
> @@ -1,20 +1,24 @@
> [...]
>  
>  stdenv.mkDerivation {
> -  name = "iaca-3.0";
> +  pname = "iaca";
> +  version = "3.0";
> +
>    src = requireFile {
>      name = "iaca-version-v3.0-lin64.zip";

changed, thank you very much
