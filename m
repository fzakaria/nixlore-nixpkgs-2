From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtw88: 2021-04-19 to 2022-05-08, removed broken mark.
Date: Wed, 25 May 2022 13:50:44 +0000
Message-ID: <174222.rc881679649@nixpkgs.nixlore.dev>
In-Reply-To: <174222.rc881641567@nixpkgs.nixlore.dev>
References: <174222@nixpkgs.nixlore.dev> <174222.rc881641567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174222#discussion_r881679649
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtw88/default.nix b/pkgs/os-specific/linux/rtw88/default.nix
> @@ -5,13 +5,13 @@ let
> [...]
> +  version = "unstable-2022-05-08";
>  
>    src = fetchFromGitHub {
>      owner = "lwfinger";
>      repo = "rtw88";
> -    rev = "0f3cc6a5973bc386d9cb542fc85a6ba027edff5d";
> -    hash = "sha256-PRzWXC1lre8gt1GfVdnaG836f5YK57P9a8tG20yef0w=";
> +    rev = "ce979583dff5fc2f6cbce354c3e2dceafee454ca";

Oh thanks for letting me know, and also for the review! Fixed.
