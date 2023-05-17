From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanjuuni: 0.3 -> 0.4
Date: Wed, 17 May 2023 14:26:44 +0000
Message-ID: <218516.rc1196610690@nixpkgs.nixlore.dev>
In-Reply-To: <218516.rc1195589423@nixpkgs.nixlore.dev>
References: <218516@nixpkgs.nixlore.dev> <218516.rc1195589423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218516#discussion_r1196610690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/sanjuuni/default.nix b/pkgs/tools/graphics/sanjuuni/default.nix
> @@ -36,7 +36,8 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      homepage = "https://github.com/MCJack123/sanjuuni";
> -    description = "A command-line tool that converts images and videos into a format that can be displayed in ComputerCraft";
> +    description =
> +      "A command-line tool that converts images and videos into a format that can be displayed in ComputerCraft";

I just tried that myself and nixpkgs-fmt does not do this, only nixmft and maybe possible alejandra have outdated idea of 80 character line lengths.
