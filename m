From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2; unstable-2023-07-03 -> 2.12-rc1
Date: Tue, 11 Jul 2023 13:29:58 +0000
Message-ID: <242838.rc1259742110@nixpkgs.nixlore.dev>
In-Reply-To: <242838.patch.9cf6fd89654c@nixpkgs.nixlore.dev>
References: <242838@nixpkgs.nixlore.dev> <242838.patch.9cf6fd89654c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242838#discussion_r1259742110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/default.nix b/pkgs/tools/misc/grub/default.nix
> @@ -49,8 +49,8 @@ let
>  
>    src = fetchFromSavannah {
>      repo = "grub";
> -    rev = "6425c12cd77ad51ad24be84c092aefacf0875089";
> -    hash = "sha256-PSCa993Reph6w9+leE4a/9E6vIALdOqU3FZEPwasFyk=";
> +    rev = "grub-2.12-rc1";

Shouldn't the version number be substituted here?
