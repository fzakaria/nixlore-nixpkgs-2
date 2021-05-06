From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Disnix style fixes
Date: Thu, 06 May 2021 17:21:25 +0000
Message-ID: <121936.rc627623000@nixpkgs.nixlore.dev>
In-Reply-To: <121936.patch.a4c768fccd82@nixpkgs.nixlore.dev>
References: <121936@nixpkgs.nixlore.dev> <121936.patch.a4c768fccd82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121936#discussion_r627623000
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/disnix/dydisnix/default.nix b/pkgs/tools/package-management/disnix/dydisnix/default.nix
> @@ -13,13 +15,16 @@ stdenv.mkDerivation rec {
> [...]
>      ./bootstrap
>    '';
>  
>    meta = {
>      description = "A toolset enabling self-adaptive redeployment on top of Disnix";
> -    longDescription = "Dynamic Disnix is a (very experimental!) prototype extension framework for Disnix supporting dynamic (re)deployment of service-oriented systems.";
> +    longDescription = ''
> +      Dynamic Disnix is a (very experimental!) prototype extension framework for Disnix supporting dynamic (re)deployment of service-oriented systems."

There's an extra trailing `"` here still
